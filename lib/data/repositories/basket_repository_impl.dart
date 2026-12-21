import '../../core/result.dart';
import '../../domain/entities/basket_line.dart';
import '../../domain/entities/event.dart';
import '../../domain/repositories/basket_repository.dart';
import '../datasources/basket_local_datasource.dart';

class BasketRepositoryImpl implements BasketRepository {
  final BasketLocalDataSource local;
  const BasketRepositoryImpl(this.local);

  @override
  Future<int> quantityOf(String eventId) async => local.quantityOf(eventId);

  @override
  Future<Result<BasketLine>> saveLine(Event event, int quantity) async {
    local.save(event.id, quantity);
    return Success(BasketLine(event: event, quantity: quantity));
  }

  @override
  Future<void> clear() async => local.clear();
}
