part of 'events_bloc.dart';

sealed class EventsEvent extends Equatable {
  const EventsEvent();

  @override
  List<Object?> get props => [];
}

final class EventsRequested extends EventsEvent {
  final int page;
  final int limit;
  const EventsRequested({this.page = 1, this.limit = 10});

  @override
  List<Object?> get props => [page, limit];
}

final class EventDetailRequested extends EventsEvent {
  final String id;
  const EventDetailRequested(this.id);

  @override
  List<Object?> get props => [id];
}
