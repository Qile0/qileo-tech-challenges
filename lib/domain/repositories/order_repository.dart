import '../../core/result.dart';
import '../entities/cart_item.dart';
import '../entities/order.dart';

abstract interface class OrderRepository {
  Future<Result<Order>> placeOrder(List<CartItem> items);
}
