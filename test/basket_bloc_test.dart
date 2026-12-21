import 'package:bloc_test/bloc_test.dart';
import 'package:test/test.dart';
import 'package:ticketlite/domain/entities/basket_line.dart';
import 'package:ticketlite/injection.dart';
import 'package:ticketlite/presentation/basket/basket_bloc.dart';

import 'fixtures.dart';

void main() {
  late Injection di;

  setUp(() => di = Injection(latency: Duration.zero));

  group('BasketBloc - ajout de billets', () {
    blocTest<BasketBloc, BasketState>(
      'ajouter un billet émet un état contenant la ligne',
      build: () => di.basketBloc(),
      act: (bloc) => bloc.add(TicketsAdded(jazz)),
      expect: () => [
        BasketState(lines: [BasketLine(event: jazz, quantity: 1)]),
      ],
    );

    blocTest<BasketBloc, BasketState>(
      'ajouter deux fois le même événement cumule la quantité',
      build: () => di.basketBloc(),
      act: (bloc) => bloc
        ..add(TicketsAdded(jazz))
        ..add(TicketsAdded(jazz, quantity: 2)),
      expect: () => [
        BasketState(lines: [BasketLine(event: jazz, quantity: 1)]),
        BasketState(lines: [BasketLine(event: jazz, quantity: 3)]),
      ],
    );

    blocTest<BasketBloc, BasketState>(
      'ajouter deux événements différents',
      build: () => di.basketBloc(),
      act: (bloc) => bloc
        ..add(TicketsAdded(jazz))
        ..add(TicketsAdded(standUp)),
      expect: () => [
        BasketState(lines: [BasketLine(event: jazz, quantity: 1)]),
        BasketState(lines: [
          BasketLine(event: jazz, quantity: 1),
          BasketLine(event: standUp, quantity: 1),
        ]),
      ],
    );

    blocTest<BasketBloc, BasketState>(
      'exactement 4 billets d\'un coup est autorisé',
      build: () => di.basketBloc(),
      act: (bloc) => bloc.add(TicketsAdded(jazz, quantity: 4)),
      expect: () => [
        BasketState(lines: [BasketLine(event: jazz, quantity: 4)]),
      ],
    );

    blocTest<BasketBloc, BasketState>(
      'plus de 4 billets cumulés pour un événement -> failure',
      build: () => di.basketBloc(),
      act: (bloc) => bloc
        ..add(TicketsAdded(jazz, quantity: 3))
        ..add(TicketsAdded(jazz, quantity: 2)),
      expect: () => [
        BasketState(lines: [BasketLine(event: jazz, quantity: 3)]),
        isA<BasketState>()
            .having((s) => s.status, 'status', BasketStatus.failure)
            .having((s) => s.errorMessage, 'errorMessage', 'Maximum 4 billets par événement')
            .having((s) => s.lines, 'lines', [BasketLine(event: jazz, quantity: 3)]),
      ],
    );

    blocTest<BasketBloc, BasketState>(
      'événement complet -> status failure',
      build: () => di.basketBloc(),
      act: (bloc) => bloc.add(TicketsAdded(festival)),
      expect: () => [
        isA<BasketState>()
            .having((s) => s.status, 'status', BasketStatus.failure)
            .having((s) => s.lines, 'lines', isEmpty),
      ],
    );

    blocTest<BasketBloc, BasketState>(
      'les places restantes sont vérifiées sur la quantité cumulée',
      build: () => di.basketBloc(),
      act: (bloc) => bloc
        ..add(TicketsAdded(standUp, quantity: 2))
        ..add(TicketsAdded(standUp, quantity: 2)),
      expect: () => [
        BasketState(lines: [BasketLine(event: standUp, quantity: 2)]),
        isA<BasketState>()
            .having((s) => s.status, 'status', BasketStatus.failure)
            .having((s) => s.lines, 'lines', [BasketLine(event: standUp, quantity: 2)]),
      ],
    );
  });

  group('BasketBloc - réservation', () {
    blocTest<BasketBloc, BasketState>(
      'réservation -> [confirming, success] avec la réservation et un panier vidé',
      build: () => di.basketBloc(),
      seed: () => BasketState(lines: [
        BasketLine(event: jazz, quantity: 2),
        BasketLine(event: standUp, quantity: 1),
      ]),
      act: (bloc) => bloc.add(const BookingRequested()),
      expect: () => [
        isA<BasketState>().having((s) => s.status, 'status', BasketStatus.confirming),
        isA<BasketState>()
            .having((s) => s.status, 'status', BasketStatus.success)
            .having((s) => s.lines, 'lines', isEmpty)
            .having((s) => s.booking?.reference, 'booking.reference', 'BK-2026-0001')
            .having((s) => s.booking?.amount, 'booking.amount', 82.5)
            .having((s) => s.booking?.ticketCount, 'booking.ticketCount', 3)
            .having((s) => s.booking?.confirmedAt, 'booking.confirmedAt',
                DateTime.utc(2026, 12, 21, 10)),
      ],
    );

    blocTest<BasketBloc, BasketState>(
      'réservation sur panier vide -> [confirming, failure]',
      build: () => di.basketBloc(),
      act: (bloc) => bloc.add(const BookingRequested()),
      expect: () => [
        isA<BasketState>().having((s) => s.status, 'status', BasketStatus.confirming),
        isA<BasketState>()
            .having((s) => s.status, 'status', BasketStatus.failure)
            .having((s) => s.errorMessage, 'errorMessage', 'Le panier est vide'),
      ],
    );
  });
}
