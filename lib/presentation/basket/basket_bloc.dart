import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../core/result.dart';
import '../../domain/entities/basket_line.dart';
import '../../domain/entities/booking.dart';
import '../../domain/entities/event.dart';
import '../../domain/usecases/add_tickets.dart';
import '../../domain/usecases/confirm_booking.dart';

part 'basket_event.dart';
part 'basket_state.dart';

class BasketBloc extends Bloc<BasketEvent, BasketState> {
  final AddTickets _addTickets;
  final ConfirmBooking _confirmBooking;

  BasketBloc({required AddTickets addTickets, required ConfirmBooking confirmBooking})
      : _addTickets = addTickets,
        _confirmBooking = confirmBooking,
        super(BasketState.initial()) {
    on<TicketsAdded>(_onTicketsAdded);
    on<BookingRequested>(_onBookingRequested);
  }

  Future<void> _onTicketsAdded(TicketsAdded event, Emitter<BasketState> emit) async {
    final result = await _addTickets(AddTicketsParams(event.event, event.quantity));
    switch (result) {
      case Success(value: final line):
        final index = state.lines.indexWhere((l) => l.event.id == line.event.id);
        if (index >= 0) {
          state.lines[index] = line;
        } else {
          state.lines.add(line);
        }
        emit(state.copyWith(lines: state.lines, status: BasketStatus.idle));
      case Err(:final failure):
        emit(state.copyWith(status: BasketStatus.failure, errorMessage: failure.message));
    }
  }

  void _onBookingRequested(BookingRequested event, Emitter<BasketState> emit) {
    emit(state.copyWith(status: BasketStatus.confirming));
    _confirmBooking(ConfirmBookingParams(lines: state.lines)).then((result) {
      switch (result) {
        case Success(value: final booking):
          emit(BasketState(lines: const [], status: BasketStatus.success, booking: booking));
        case Err(:final failure):
          emit(state.copyWith(status: BasketStatus.failure, errorMessage: failure.message));
      }
    });
  }
}
