import '../../core/result.dart';
import '../entities/cart_item.dart';
import '../entities/product.dart';

abstract interface class CartRepository {
  /// Quantité actuellement dans le panier pour ce produit (0 si absent).
  Future<int> quantityOf(String productId);

  /// Enregistre la ligne et la renvoie avec sa nouvelle quantité.
  Future<Result<CartItem>> saveItem(Product product, int quantity);

  Future<void> clear();
}
