import 'package:equatable/equatable.dart';

class Order extends Equatable {
  final String id;
  final double total;
  final int itemCount;
  final DateTime createdAt;

  const Order({
    required this.id,
    required this.total,
    required this.itemCount,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, total, itemCount, createdAt];
}
