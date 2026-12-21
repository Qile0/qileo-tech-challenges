part of 'basket_bloc.dart';

sealed class BasketEvent extends Equatable {
  const BasketEvent();

  @override
  List<Object?> get props => [];
}

final class TicketsAdded extends BasketEvent {
  final Event event;
  final int quantity;
  const TicketsAdded(this.event, {this.quantity = 1});

  @override
  List<Object?> get props => [event, quantity];
}

final class BookingRequested extends BasketEvent {
  const BookingRequested();
}
