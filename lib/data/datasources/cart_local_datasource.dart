/// Stockage local du panier (en mémoire) : productId -> quantité.
class CartLocalDataSource {
  final Map<String, int> _quantities = {};

  int quantityOf(String productId) => _quantities[productId] ?? 0;

  void save(String productId, int quantity) => _quantities[productId] = quantity;

  void clear() => _quantities.clear();
}
