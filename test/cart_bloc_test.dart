import 'package:bloc_test/bloc_test.dart';
import 'package:shoplite/domain/entities/cart_item.dart';
import 'package:shoplite/injection.dart';
import 'package:shoplite/presentation/cart/cart_bloc.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

void main() {
  late Injection di;

  setUp(() => di = Injection(latency: Duration.zero));

  group('CartBloc - ajout', () {
    blocTest<CartBloc, CartState>(
      'ajouter un produit émet un état contenant la ligne',
      build: () => di.cartBloc(),
      act: (bloc) => bloc.add(const CartItemAdded(keyboard)),
      expect: () => [
        const CartState(items: [CartItem(product: keyboard, quantity: 1)]),
      ],
    );

    blocTest<CartBloc, CartState>(
      'ajouter deux fois le même produit cumule la quantité',
      build: () => di.cartBloc(),
      act: (bloc) => bloc
        ..add(const CartItemAdded(keyboard))
        ..add(const CartItemAdded(keyboard, quantity: 2)),
      expect: () => [
        const CartState(items: [CartItem(product: keyboard, quantity: 1)]),
        const CartState(items: [CartItem(product: keyboard, quantity: 3)]),
      ],
    );

    blocTest<CartBloc, CartState>(
      'ajouter deux produits différents',
      build: () => di.cartBloc(),
      act: (bloc) => bloc
        ..add(const CartItemAdded(keyboard))
        ..add(const CartItemAdded(mousePad)),
      expect: () => [
        const CartState(items: [CartItem(product: keyboard, quantity: 1)]),
        const CartState(items: [
          CartItem(product: keyboard, quantity: 1),
          CartItem(product: mousePad, quantity: 1),
        ]),
      ],
    );

    blocTest<CartBloc, CartState>(
      'produit en rupture -> status failure',
      build: () => di.cartBloc(),
      act: (bloc) => bloc.add(const CartItemAdded(mouse)),
      expect: () => [
        isA<CartState>()
            .having((s) => s.status, 'status', CartStatus.failure)
            .having((s) => s.items, 'items', isEmpty),
      ],
    );
  });

  group('CartBloc - checkout', () {
    blocTest<CartBloc, CartState>(
      'checkout -> [checkingOut, success] avec la commande et un panier vidé',
      build: () => di.cartBloc(),
      seed: () => const CartState(items: [
        CartItem(product: keyboard, quantity: 2),
        CartItem(product: mousePad, quantity: 1),
      ]),
      act: (bloc) => bloc.add(const CheckoutRequested()),
      expect: () => [
        isA<CartState>().having((s) => s.status, 'status', CartStatus.checkingOut),
        isA<CartState>()
            .having((s) => s.status, 'status', CartStatus.success)
            .having((s) => s.items, 'items', isEmpty)
            .having((s) => s.order?.total, 'order.total', 58.5)
            .having((s) => s.order?.itemCount, 'order.itemCount', 3)
            .having((s) => s.order?.createdAt, 'order.createdAt', DateTime.utc(2026, 12, 11, 16)),
      ],
    );

    blocTest<CartBloc, CartState>(
      'checkout sur panier vide -> [checkingOut, failure]',
      build: () => di.cartBloc(),
      act: (bloc) => bloc.add(const CheckoutRequested()),
      expect: () => [
        isA<CartState>().having((s) => s.status, 'status', CartStatus.checkingOut),
        isA<CartState>()
            .having((s) => s.status, 'status', CartStatus.failure)
            .having((s) => s.errorMessage, 'errorMessage', 'Le panier est vide'),
      ],
    );
  });
}
