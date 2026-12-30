import 'package:equatable/equatable.dart';

import '../../domain/entities/delivery.dart';

sealed class DeliveriesEvent extends Equatable {
  const DeliveriesEvent();

  @override
  List<Object?> get props => [];
}

/// Ouverture de l'écran.
class DeliveriesRequested extends DeliveriesEvent {
  const DeliveriesRequested();
}

/// L'utilisateur tape dans le champ de recherche (un event par frappe).
class DeliveriesSearched extends DeliveriesEvent {
  const DeliveriesSearched(this.query);
  final String query;

  @override
  List<Object?> get props => [query];
}

/// Le livreur change le statut d'un colis.
class DeliveryStatusChanged extends DeliveriesEvent {
  const DeliveryStatusChanged(this.delivery, this.newStatus);
  final Delivery delivery;
  final DeliveryStatus newStatus;

  @override
  List<Object?> get props => [delivery, newStatus];
}
