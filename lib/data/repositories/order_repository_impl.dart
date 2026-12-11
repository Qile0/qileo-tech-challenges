import 'dart:convert';

import '../../core/exceptions.dart';
import '../../core/failures.dart';
import '../../core/result.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/fake_remote_datasource.dart';
import '../models/order_model.dart';

class OrderRepositoryImpl implements OrderRepository {
  final FakeRemoteDataSource remote;
  const OrderRepositoryImpl(this.remote);

  @override
  Future<Result<Order>> placeOrder(List<CartItem> items) async {
    try {
      final raw = await remote.postOrder([
        for (final item in items) {'product_id': item.product.id, 'quantity': item.quantity},
      ]);
      final body = jsonDecode(raw) as Map<String, dynamic>;
      return Success(OrderModel.fromJson(body['data'] as Map<String, dynamic>).toEntity());
    } on ServerException catch (e) {
      return Err(ServerFailure(e.message));
    }
  }
}
