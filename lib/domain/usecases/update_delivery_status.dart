import '../../core/result.dart';
import '../../core/usecase.dart';
import '../entities/delivery.dart';
import '../repositories/delivery_repository.dart';

class UpdateDeliveryStatusParams {
  const UpdateDeliveryStatusParams({
    required this.delivery,
    required this.newStatus,
  });

  final Delivery delivery;
  final DeliveryStatus newStatus;
}

class UpdateDeliveryStatus
    implements UseCase<Delivery, UpdateDeliveryStatusParams> {
  const UpdateDeliveryStatus(this.repository);
  final DeliveryRepository repository;

  @override
  Future<Result<Delivery>> call(UpdateDeliveryStatusParams params) async {
    // TODO(étape 2) : appliquer la règle métier, puis enregistrer.
    throw UnimplementedError();
  }
}
