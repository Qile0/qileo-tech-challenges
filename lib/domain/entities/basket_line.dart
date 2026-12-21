import 'package:equatable/equatable.dart';

import 'event.dart';

class BasketLine extends Equatable {
  final Event event;
  final int quantity;

  const BasketLine({required this.event, required this.quantity});

  double get lineTotal => event.price * quantity;

  @override
  List<Object?> get props => [event];
}
