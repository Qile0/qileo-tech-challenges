/// Stockage local du panier (en mémoire) : eventId -> nombre de billets.
class BasketLocalDataSource {
  final Map<String, int> _tickets = {};

  int quantityOf(String eventId) => _tickets[eventId] ?? 0;

  void save(String eventId, int quantity) => _tickets[eventId] = quantity;

  void clear() => _tickets.clear();
}
