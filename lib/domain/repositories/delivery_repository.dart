import '../../core/result.dart';
import '../entities/delivery.dart';

abstract interface class DeliveryRepository {
  Future<Result<List<Delivery>>> getDeliveries();

  Future<Result<List<Delivery>>> searchDeliveries(String query);

  /// Enregistre le nouveau statut et renvoie la livraison à jour.
  Future<Result<Delivery>> updateStatus(String id, DeliveryStatus status);
}
