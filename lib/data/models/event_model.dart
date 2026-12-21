import '../../domain/entities/event.dart';

class EventModel {
  final String id;
  final String title;
  final String venue;
  final double price;
  final int remainingSeats;
  final DateTime startsAt;
  final List<String> artists;

  const EventModel({
    required this.id,
    required this.title,
    required this.venue,
    required this.price,
    required this.remainingSeats,
    required this.startsAt,
    required this.artists,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id'] as String,
      title: json['title'] as String,
      venue: json['venue'] as String?,
      price: json['price'] as double,
      remainingSeats: json['remaining_seats'] as int,
      startsAt: DateTime.parse(json['starts_at'] as String),
      artists: json['artists'] as List<String>,
    );
  }

  Event toEntity() => Event(
        id: id,
        title: title,
        venue: venue,
        price: price,
        remainingSeats: remainingSeats,
        startsAt: startsAt,
        artists: artists,
      );
}
