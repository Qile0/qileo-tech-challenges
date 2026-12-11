import '../../domain/entities/order.dart';

class OrderModel {
  final String id;
  final double total;
  final int itemCount;
  final DateTime createdAt;

  const OrderModel({
    required this.id,
    required this.total,
    required this.itemCount,
    required this.createdAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String,
      total: (json['total'] as num).toDouble(),
      itemCount: json['item_count'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Order toEntity() => Order(id: id, total: total, itemCount: itemCount, createdAt: createdAt);
}
