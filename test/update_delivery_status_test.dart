import 'package:bloc_test/bloc_test.dart';
import 'package:colistrack/core/failures.dart';
import 'package:colistrack/core/result.dart';
import 'package:colistrack/data/datasources/fake_delivery_api.dart';
import 'package:colistrack/data/repositories/delivery_repository_impl.dart';
import 'package:colistrack/domain/entities/delivery.dart';
import 'package:colistrack/domain/usecases/update_delivery_status.dart';
import 'package:colistrack/injection.dart';
import 'package:colistrack/presentation/deliveries/deliveries_bloc.dart';
import 'package:colistrack/presentation/deliveries/deliveries_event.dart';
import 'package:colistrack/presentation/deliveries/deliveries_state.dart';
import 'package:test/test.dart';

const pending = Delivery(
  id: 'd1',
  recipient: 'Alice Martin',
  city: 'Paris',
  status: DeliveryStatus.pending,
);
const inProgress = Delivery(
  id: 'd2',
  recipient: 'Karim Benali',
  city: 'Pau',
  status: DeliveryStatus.inProgress,
);
const delivered = Delivery(
  id: 'd3',
  recipient: 'Julie Petit',
  city: 'Lyon',
  status: DeliveryStatus.delivered,
);

void main() {
  group('Use case', () {
    late FakeDeliveryApi api;
    late UpdateDeliveryStatus updateStatus;

    setUp(() {
      api = FakeDeliveryApi();
      updateStatus = UpdateDeliveryStatus(DeliveryRepositoryImpl(api));
    });

    Future<Result<Delivery>> change(Delivery delivery, DeliveryStatus status) =>
        updateStatus(
          UpdateDeliveryStatusParams(delivery: delivery, newStatus: status),
        );

    Matcher failsWith<F extends Failure>() =>
        isA<Err<Delivery>>().having((e) => e.failure, 'failure', isA<F>());

    Matcher succeedsWith(DeliveryStatus status) => isA<Success<Delivery>>()
        .having((s) => s.value.status, 'statut', status);

    test('en attente → en cours : accepté', () async {
      expect(
        await change(pending, DeliveryStatus.inProgress),
        succeedsWith(DeliveryStatus.inProgress),
      );
    });

    test('en cours → livré : accepté', () async {
      expect(
        await change(inProgress, DeliveryStatus.delivered),
        succeedsWith(DeliveryStatus.delivered),
      );
    });

    for (final (delivery, status) in [
      (pending, DeliveryStatus.delivered),
      (pending, DeliveryStatus.pending),
      (inProgress, DeliveryStatus.pending),
      (delivered, DeliveryStatus.pending),
      (delivered, DeliveryStatus.inProgress),
    ]) {
      test(
        '${delivery.status.name} → ${status.name} : refusé sans appeler l\'API',
        () async {
          expect(
            await change(delivery, status),
            failsWith<InvalidTransitionFailure>(),
          );
          expect(api.patchCalls, 0);
        },
      );
    }

    test('serveur indisponible → ServerFailure', () async {
      api.serverDown = true;
      expect(
        await change(pending, DeliveryStatus.inProgress),
        failsWith<ServerFailure>(),
      );
    });

    test('livraison inconnue → NotFoundFailure', () async {
      const unknown = Delivery(
        id: 'd99',
        recipient: 'Inconnu',
        city: 'Nice',
        status: DeliveryStatus.pending,
      );
      expect(
        await change(unknown, DeliveryStatus.inProgress),
        failsWith<NotFoundFailure>(),
      );
    });
  });

  group('Bloc', () {
    blocTest<DeliveriesBloc, DeliveriesState>(
      'met à jour la livraison dans la liste, sans toucher aux autres',
      build: () => buildDeliveriesBloc(FakeDeliveryApi()),
      seed: () => const DeliveriesLoaded([pending, inProgress]),
      act: (bloc) => bloc.add(
        const DeliveryStatusChanged(pending, DeliveryStatus.inProgress),
      ),
      wait: const Duration(milliseconds: 50),
      expect: () => [
        isA<DeliveriesLoaded>()
            .having((s) => s.updateError, 'updateError', isNull)
            .having(
          (s) => [for (final d in s.deliveries) (d.id, d.status)],
          'livraisons',
          [
            ('d1', DeliveryStatus.inProgress),
            ('d2', DeliveryStatus.inProgress),
          ],
        ),
      ],
    );

    blocTest<DeliveriesBloc, DeliveriesState>(
      'garde la liste affichée et expose le message en cas de refus',
      build: () => buildDeliveriesBloc(FakeDeliveryApi()),
      seed: () => const DeliveriesLoaded([delivered]),
      act: (bloc) => bloc.add(
        const DeliveryStatusChanged(delivered, DeliveryStatus.pending),
      ),
      wait: const Duration(milliseconds: 50),
      expect: () => [
        isA<DeliveriesLoaded>()
            .having((s) => s.deliveries, 'livraisons', [delivered]).having(
                (s) => s.updateError, 'updateError', isNotNull),
      ],
    );
  });
}
