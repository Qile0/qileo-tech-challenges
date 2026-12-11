import 'data/datasources/cart_local_datasource.dart';
import 'data/datasources/fake_remote_datasource.dart';
import 'data/repositories/cart_repository_impl.dart';
import 'data/repositories/order_repository_impl.dart';
import 'data/repositories/product_repository_impl.dart';
import 'domain/usecases/add_to_cart.dart';
import 'domain/usecases/checkout.dart';
import 'domain/usecases/get_product_detail.dart';
import 'domain/usecases/get_products.dart';
import 'presentation/cart/cart_bloc.dart';
import 'presentation/products/products_bloc.dart';

/// Composition root minimaliste (pas de get_it pour rester sans dépendance).
class Injection {
  final FakeRemoteDataSource remote;
  final CartLocalDataSource cartLocal;

  Injection({Duration latency = const Duration(milliseconds: 50)})
      : remote = FakeRemoteDataSource(latency: latency),
        cartLocal = CartLocalDataSource();

  ProductsBloc productsBloc() {
    final repo = ProductRepositoryImpl(remote);
    return ProductsBloc(
      getProducts: GetProducts(repo),
      getProductDetail: GetProductDetail(repo),
    );
  }

  CartBloc cartBloc() {
    final cartRepo = CartRepositoryImpl(cartLocal);
    return CartBloc(
      addToCart: AddToCart(cartRepo),
      checkout: Checkout(OrderRepositoryImpl(remote), cartRepo),
    );
  }
}
