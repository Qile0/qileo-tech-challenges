import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../core/result.dart';
import '../../domain/entities/event.dart';
import '../../domain/usecases/get_event_detail.dart';
import '../../domain/usecases/get_events.dart';

part 'events_event.dart';
part 'events_state.dart';

class EventsBloc extends Bloc<EventsEvent, EventsState> {
  final GetEvents _getEvents;
  final GetEventDetail _getEventDetail;

  EventsBloc({
    required GetEvents getEvents,
    required GetEventDetail getEventDetail,
  })  : _getEvents = getEvents,
        _getEventDetail = getEventDetail,
        super(const EventsInitial()) {
    on<EventsRequested>(_onEventsRequested);
  }

  Future<void> _onEventsRequested(
    EventsRequested event,
    Emitter<EventsState> emit,
  ) async {
    emit(const EventsLoading());
    final result = await _getEvents(GetEventsParams(page: event.page, limit: event.limit));
    switch (result) {
      case Success(:final value):
        emit(EventsLoaded(value));
    }
  }

  Future<void> _onDetailRequested(
    EventDetailRequested event,
    Emitter<EventsState> emit,
  ) async {
    emit(const EventsLoading());
    final result = await _getEventDetail(GetEventDetailParams(id: event.id));
    switch (result) {
      case Success(:final value):
        emit(EventDetailLoaded(value));
      case Err(:final failure):
        emit(EventsError(failure.message));
    }
  }
}
