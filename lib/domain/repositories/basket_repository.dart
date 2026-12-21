import '../../core/result.dart';
import '../entities/basket_line.dart';
import '../entities/event.dart';

abstract interface class BasketRepository {
  /// Nombre de billets actuellement dans le panier pour cet événement (0 si absent).
  Future<int> quantityOf(String eventId);

  /// Enregistre la ligne et la renvoie avec sa nouvelle quantité.
  Future<Result<BasketLine>> saveLine(Event event, int quantity);

  Future<void> clear();
}
