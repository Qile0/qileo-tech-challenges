import '../../core/result.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_local_datasource.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource local;
  const CartRepositoryImpl(this.local);

  @override
  Future<int> quantityOf(String productId) async => local.quantityOf(productId);

  @override
  Future<Result<CartItem>> saveItem(Product product, int quantity) async {
    local.save(product.id, quantity);
    return Success(CartItem(product: product, quantity: quantity));
  }

  @override
  Future<void> clear() async => local.clear();
}
