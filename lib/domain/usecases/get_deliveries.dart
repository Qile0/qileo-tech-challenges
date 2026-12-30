import '../../core/result.dart';
import '../../core/usecase.dart';
import '../entities/delivery.dart';
import '../repositories/delivery_repository.dart';

class GetDeliveries implements UseCase<List<Delivery>, NoParams> {
  const GetDeliveries(this._repository);
  final DeliveryRepository _repository;

  @override
  Future<Result<List<Delivery>>> call(NoParams params) =>
      _repository.getDeliveries();
}
