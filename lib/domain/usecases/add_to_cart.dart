import '../../core/failures.dart';
import '../../core/result.dart';
import '../../core/usecase.dart';
import '../entities/cart_item.dart';
import '../entities/product.dart';
import '../repositories/cart_repository.dart';

final class AddToCartParams {
  final Product product;
  final int quantity;
  const AddToCartParams({required this.product, this.quantity = 1});
}

/// Ajoute [quantity] exemplaires au panier en respectant le stock disponible.
/// Renvoie la ligne de panier mise à jour (quantité cumulée).
class AddToCart implements UseCase<CartItem, AddToCartParams> {
  final CartRepository repository;
  const AddToCart(this.repository);

  @override
  Future<Result<CartItem>> call(AddToCartParams params) async {
    final current = await repository.quantityOf(params.product.id);
    final wanted = current + params.quantity;
    if (wanted > params.product.stock) {
      return Err(OutOfStockFailure(
        'Stock insuffisant pour ${params.product.name} '
        '(demandé: $wanted, disponible: ${params.product.stock})',
      ));
    }
    return repository.saveItem(params.product, wanted);
  }
}
