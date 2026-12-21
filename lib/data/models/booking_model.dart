import '../../domain/entities/booking.dart';

class BookingModel {
  final String reference;
  final double amount;
  final int ticketCount;
  final DateTime confirmedAt;

  const BookingModel({
    required this.reference,
    required this.amount,
    required this.ticketCount,
    required this.confirmedAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      reference: json['reference'] as String,
      amount: (json['amount'] as num).toDouble(),
      ticketCount: json['ticket_count'] as int,
      confirmedAt: DateTime.parse(json['confirmed_at'] as String),
    );
  }

  Booking toEntity() => Booking(
        reference: reference,
        amount: amount,
        ticketCount: ticketCount,
        confirmedAt: confirmedAt,
      );
}
