import 'data/datasources/basket_local_datasource.dart';
import 'data/datasources/fake_remote_datasource.dart';
import 'data/repositories/basket_repository_impl.dart';
import 'data/repositories/booking_repository_impl.dart';
import 'data/repositories/event_repository_impl.dart';
import 'domain/usecases/add_tickets.dart';
import 'domain/usecases/confirm_booking.dart';
import 'domain/usecases/get_event_detail.dart';
import 'domain/usecases/get_events.dart';
import 'presentation/basket/basket_bloc.dart';
import 'presentation/events/events_bloc.dart';

/// Composition root minimaliste (pas de get_it pour rester sans dépendance).
class Injection {
  final FakeRemoteDataSource remote;
  final BasketLocalDataSource basketLocal;

  Injection({Duration latency = const Duration(milliseconds: 50)})
      : remote = FakeRemoteDataSource(latency: latency),
        basketLocal = BasketLocalDataSource();

  EventsBloc eventsBloc() {
    final repo = EventRepositoryImpl(remote);
    return EventsBloc(
      getEvents: GetEvents(repo),
      getEventDetail: GetEventDetail(repo),
    );
  }

  BasketBloc basketBloc() {
    final basketRepo = BasketRepositoryImpl(basketLocal);
    return BasketBloc(
      addTickets: AddTickets(basketRepo),
      confirmBooking: ConfirmBooking(BookingRepositoryImpl(remote), basketRepo),
    );
  }
}
