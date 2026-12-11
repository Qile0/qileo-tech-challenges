import '../../core/failures.dart';
import '../../core/result.dart';
import '../../core/usecase.dart';
import '../entities/cart_item.dart';
import '../entities/order.dart';
import '../repositories/cart_repository.dart';
import '../repositories/order_repository.dart';

final class CheckoutParams {
  final List<CartItem> items;
  const CheckoutParams({required this.items});
}

class Checkout implements UseCase<Order, CheckoutParams> {
  final OrderRepository orderRepository;
  final CartRepository cartRepository;
  const Checkout(this.orderRepository, this.cartRepository);

  @override
  Future<Result<Order>> call(CheckoutParams params) async {
    if (params.items.isEmpty) return const Err(EmptyCartFailure());

    final result = await orderRepository.placeOrder(params.items);
    if (result is Success<Order>) await cartRepository.clear();
    return result;
  }
}
