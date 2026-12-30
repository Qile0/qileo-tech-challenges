import 'package:equatable/equatable.dart';

enum DeliveryStatus { pending, inProgress, delivered }

class Delivery extends Equatable {
  const Delivery({
    required this.id,
    required this.recipient,
    required this.city,
    required this.status,
  });

  final String id;
  final String recipient;
  final String city;
  final DeliveryStatus status;

  @override
  List<Object?> get props => [id, recipient, city, status];
}
