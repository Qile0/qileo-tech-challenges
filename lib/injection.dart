import 'data/datasources/fake_delivery_api.dart';
import 'data/repositories/delivery_repository_impl.dart';
import 'domain/usecases/get_deliveries.dart';
import 'domain/usecases/search_deliveries.dart';
import 'domain/usecases/update_delivery_status.dart';
import 'presentation/deliveries/deliveries_bloc.dart';

/// Assemble les dépendances de l'application.
DeliveriesBloc buildDeliveriesBloc(FakeDeliveryApi api) {
  final repository = DeliveryRepositoryImpl(api);
  return DeliveriesBloc(
    getDeliveries: GetDeliveries(repository),
    searchDeliveries: SearchDeliveries(repository),
    updateDeliveryStatus: UpdateDeliveryStatus(repository),
  );
}
