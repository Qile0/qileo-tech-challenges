import '../../core/result.dart';
import '../../core/usecase.dart';
import '../entities/delivery.dart';
import '../repositories/delivery_repository.dart';

class SearchDeliveries implements UseCase<List<Delivery>, String> {
  const SearchDeliveries(this._repository);
  final DeliveryRepository _repository;

  @override
  Future<Result<List<Delivery>>> call(String query) =>
      _repository.searchDeliveries(query.trim());
}
