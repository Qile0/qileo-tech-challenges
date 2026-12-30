import 'package:equatable/equatable.dart';

import '../../domain/entities/delivery.dart';

sealed class DeliveriesState extends Equatable {
  const DeliveriesState();

  @override
  List<Object?> get props => [];
}

class DeliveriesInitial extends DeliveriesState {
  const DeliveriesInitial();
}

class DeliveriesLoading extends DeliveriesState {
  const DeliveriesLoading();
}

class DeliveriesLoaded extends DeliveriesState {
  const DeliveriesLoaded(this.deliveries, {this.updateError});
  final List<Delivery> deliveries;

  /// Message affiché quand un changement de statut échoue. La liste, elle,
  /// reste affichée.
  final String? updateError;

  @override
  List<Object?> get props => [deliveries, updateError];
}

class DeliveriesError extends DeliveriesState {
  const DeliveriesError(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}
