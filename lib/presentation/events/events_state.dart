part of 'events_bloc.dart';

sealed class EventsState extends Equatable {
  const EventsState();

  @override
  List<Object?> get props => [];
}

final class EventsInitial extends EventsState {
  const EventsInitial();
}

final class EventsLoading extends EventsState {
  EventsLoading();
}

final class EventsLoaded extends EventsState {
  final List<Event> events;
  const EventsLoaded(this.events);

  @override
  List<Object?> get props => [events];
}

final class EventDetailLoaded extends EventsState {
  final Event event;
  const EventDetailLoaded(this.event);

  @override
  List<Object?> get props => [event];
}

final class EventsError extends EventsState {
  final String message;
  const EventsError(this.message);

  @override
  List<Object?> get props => [message];
}
