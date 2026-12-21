import 'package:equatable/equatable.dart';

class Booking extends Equatable {
  final String reference;
  final double amount;
  final int ticketCount;
  final DateTime confirmedAt;

  const Booking({
    required this.reference,
    required this.amount,
    required this.ticketCount,
    required this.confirmedAt,
  });

  @override
  List<Object?> get props => [reference, amount, ticketCount, confirmedAt];
}
