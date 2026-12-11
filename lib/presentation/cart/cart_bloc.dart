import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../core/result.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/add_to_cart.dart';
import '../../domain/usecases/checkout.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final AddToCart _addToCart;
  final Checkout _checkout;

  CartBloc({required AddToCart addToCart, required Checkout checkout})
      : _addToCart = addToCart,
        _checkout = checkout,
        super(CartState.initial()) {
    on<CartItemAdded>(_onItemAdded);
    on<CheckoutRequested>(_onCheckoutRequested);
  }

  Future<void> _onItemAdded(CartItemAdded event, Emitter<CartState> emit) async {
    final result = await _addToCart(event.product);
    switch (result) {
      case Success(value: final item):
        final index = state.items.indexWhere((i) => i.product.id == item.product.id);
        if (index >= 0) {
          state.items[index] = item;
        } else {
          state.items.add(item);
        }
        emit(state.copyWith(items: state.items, status: CartStatus.idle));
      case Err(:final failure):
        emit(state.copyWith(status: CartStatus.failure, errorMessage: failure.message));
    }
  }

  void _onCheckoutRequested(CheckoutRequested event, Emitter<CartState> emit) {
    emit(state.copyWith(status: CartStatus.checkingOut));
    _checkout(CheckoutParams(items: state.items)).then((result) {
      switch (result) {
        case Success(value: final order):
          emit(CartState(items: const [], status: CartStatus.success, order: order));
        case Err(:final failure):
          emit(state.copyWith(status: CartStatus.failure, errorMessage: failure.message));
      }
    });
  }
}
