import '../../domain/entities/delivery.dart';

class DeliveryModel extends Delivery {
  const DeliveryModel({
    required super.id,
    required super.recipient,
    required super.city,
    required super.status,
  });

  factory DeliveryModel.fromJson(Map<String, dynamic> json) => DeliveryModel(
        id: json['id'] as String,
        recipient: json['recipient'] as String,
        city: json['city'] as String,
        status: statusFromJson(json['status'] as String),
      );

  static DeliveryStatus statusFromJson(String value) => switch (value) {
        'pending' => DeliveryStatus.pending,
        'in_progress' => DeliveryStatus.inProgress,
        'delivered' => DeliveryStatus.delivered,
        _ => throw FormatException('Statut inconnu : $value'),
      };

  static String statusToJson(DeliveryStatus status) => switch (status) {
        DeliveryStatus.pending => 'pending',
        DeliveryStatus.inProgress => 'in_progress',
        DeliveryStatus.delivered => 'delivered',
      };
}
