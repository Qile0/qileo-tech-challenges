import 'package:equatable/equatable.dart';

class Event extends Equatable {
  final String id;
  final String title;
  final String venue;
  final double price;
  final int remainingSeats;
  final DateTime startsAt;
  final List<String> artists;

  const Event({
    required this.id,
    required this.title,
    required this.venue,
    required this.price,
    required this.remainingSeats,
    required this.startsAt,
    required this.artists,
  });

  @override
  List<Object?> get props => [id, title, venue, price, remainingSeats, startsAt, artists];
}
