import 'package:bloc/bloc.dart';

import '../../core/result.dart';
import '../../core/usecase.dart';
import '../../domain/usecases/get_deliveries.dart';
import '../../domain/usecases/search_deliveries.dart';
import '../../domain/usecases/update_delivery_status.dart';
import 'deliveries_event.dart';
import 'deliveries_state.dart';

class DeliveriesBloc extends Bloc<DeliveriesEvent, DeliveriesState> {
  DeliveriesBloc({
    required this.getDeliveries,
    required this.searchDeliveries,
    required this.updateDeliveryStatus,
  }) : super(const DeliveriesInitial()) {
    on<DeliveriesRequested>(_onRequested);
    on<DeliveriesSearched>(_onSearched);
    on<DeliveryStatusChanged>(_onStatusChanged);
  }

  final GetDeliveries getDeliveries;
  final SearchDeliveries searchDeliveries;
  final UpdateDeliveryStatus updateDeliveryStatus;

  Future<void> _onRequested(
    DeliveriesRequested event,
    Emitter<DeliveriesState> emit,
  ) async {
    emit(const DeliveriesLoading());
    switch (await getDeliveries(const NoParams())) {
      case Success(:final value):
        emit(DeliveriesLoaded(value));
      case Err(:final failure):
        emit(DeliveriesError(failure.message));
    }
  }

  Future<void> _onSearched(
    DeliveriesSearched event,
    Emitter<DeliveriesState> emit,
  ) async {
    switch (await searchDeliveries(event.query)) {
      case Success(:final value):
        emit(DeliveriesLoaded(value));
      case Err(:final failure):
        emit(DeliveriesError(failure.message));
    }
  }

  Future<void> _onStatusChanged(
    DeliveryStatusChanged event,
    Emitter<DeliveriesState> emit,
  ) async {
    // TODO(étape 2) : appeler le use case et émettre le nouvel état.
    throw UnimplementedError();
  }
}
