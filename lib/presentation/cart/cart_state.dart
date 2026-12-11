part of 'cart_bloc.dart';

enum CartStatus { idle, checkingOut, success, failure }

final class CartState extends Equatable {
  final List<CartItem> items;
  final CartStatus status;
  final Order? order;
  final String? errorMessage;

  const CartState({
    required this.items,
    this.status = CartStatus.idle,
    this.order,
    this.errorMessage,
  });

  factory CartState.initial() => CartState(items: <CartItem>[]);

  double get total => items.fold(0, (sum, item) => sum + item.lineTotal);

  CartState copyWith({
    List<CartItem>? items,
    CartStatus? status,
    Order? order,
    String? errorMessage,
  }) {
    return CartState(
      items: items ?? this.items,
      status: status ?? this.status,
      order: order ?? this.order,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [items, status, order, errorMessage];
}
