import '../../core/exceptions.dart';
import '../../core/failures.dart';
import '../../core/result.dart';
import '../../domain/entities/delivery.dart';
import '../../domain/repositories/delivery_repository.dart';
import '../datasources/fake_delivery_api.dart';
import '../models/delivery_model.dart';

class DeliveryRepositoryImpl implements DeliveryRepository {
  const DeliveryRepositoryImpl(this._api);
  final FakeDeliveryApi _api;

  @override
  Future<Result<List<Delivery>>> getDeliveries() async {
    try {
      final rows = await _api.fetchDeliveries();
      return Success([for (final row in rows) DeliveryModel.fromJson(row)]);
    } on ServerException catch (e) {
      return Err(ServerFailure(e.message));
    }
  }

  @override
  Future<Result<List<Delivery>>> searchDeliveries(String query) async {
    try {
      final rows = await _api.searchDeliveries(query);
      return Success([for (final row in rows) DeliveryModel.fromJson(row)]);
    } on ServerException catch (e) {
      return Err(ServerFailure(e.message));
    }
  }

  @override
  Future<Result<Delivery>> updateStatus(
    String id,
    DeliveryStatus status,
  ) async {
    // TODO(étape 2) : appeler l'API et traduire les exceptions.
    throw UnimplementedError();
  }
}
