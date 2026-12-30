import 'package:bloc_test/bloc_test.dart';
import 'package:colistrack/data/datasources/fake_delivery_api.dart';
import 'package:colistrack/injection.dart';
import 'package:colistrack/presentation/deliveries/deliveries_bloc.dart';
import 'package:colistrack/presentation/deliveries/deliveries_event.dart';
import 'package:colistrack/presentation/deliveries/deliveries_state.dart';
import 'package:test/test.dart';

void main() {
  blocTest<DeliveriesBloc, DeliveriesState>(
    'charge les livraisons',
    build: () => buildDeliveriesBloc(FakeDeliveryApi()),
    act: (bloc) => bloc.add(const DeliveriesRequested()),
    wait: const Duration(milliseconds: 50),
    expect: () => [
      const DeliveriesLoading(),
      isA<DeliveriesLoaded>()
          .having((s) => s.deliveries.length, 'nombre de livraisons', 4),
    ],
  );

  blocTest<DeliveriesBloc, DeliveriesState>(
    'affiche une erreur si le serveur est indisponible',
    build: () => buildDeliveriesBloc(FakeDeliveryApi(serverDown: true)),
    act: (bloc) => bloc.add(const DeliveriesRequested()),
    wait: const Duration(milliseconds: 50),
    expect: () => const [
      DeliveriesLoading(),
      DeliveriesError('Serveur indisponible'),
    ],
  );
}
