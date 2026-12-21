import 'package:bloc_test/bloc_test.dart';
import 'package:test/test.dart';
import 'package:ticketlite/injection.dart';
import 'package:ticketlite/presentation/events/events_bloc.dart';

import 'fixtures.dart';

void main() {
  late Injection di;

  setUp(() => di = Injection(latency: Duration.zero));

  group('EventsBloc', () {
    test('état initial', () {
      expect(di.eventsBloc().state, const EventsInitial());
    });

    blocTest<EventsBloc, EventsState>(
      'EventsRequested -> [Loading, Loaded] avec les 4 événements',
      build: () => di.eventsBloc(),
      act: (bloc) => bloc.add(const EventsRequested()),
      expect: () => [
        const EventsLoading(),
        EventsLoaded([jazz, festival, standUp, orchestra]),
      ],
    );

    blocTest<EventsBloc, EventsState>(
      'pagination : page 2, limit 3 -> uniquement le 4e événement',
      build: () => di.eventsBloc(),
      act: (bloc) => bloc.add(const EventsRequested(page: 2, limit: 3)),
      expect: () => [
        const EventsLoading(),
        EventsLoaded([orchestra]),
      ],
    );

    blocTest<EventsBloc, EventsState>(
      'erreur serveur -> [Loading, Error]',
      build: () => di.eventsBloc(),
      act: (bloc) => bloc.add(const EventsRequested(page: 0)),
      expect: () => [
        const EventsLoading(),
        isA<EventsError>().having((s) => s.message, 'message', contains('422')),
      ],
    );

    blocTest<EventsBloc, EventsState>(
      'EventDetailRequested -> [Loading, DetailLoaded]',
      build: () => di.eventsBloc(),
      act: (bloc) => bloc.add(const EventDetailRequested('e3')),
      expect: () => [
        const EventsLoading(),
        EventDetailLoaded(standUp),
      ],
    );

    blocTest<EventsBloc, EventsState>(
      'EventDetailRequested sur un id inconnu -> [Loading, Error]',
      build: () => di.eventsBloc(),
      act: (bloc) => bloc.add(const EventDetailRequested('nope')),
      expect: () => [
        const EventsLoading(),
        const EventsError('Événement nope introuvable'),
      ],
    );
  });
}
