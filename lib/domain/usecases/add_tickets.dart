import '../../core/failures.dart';
import '../../core/result.dart';
import '../../core/usecase.dart';
import '../entities/basket_line.dart';
import '../entities/event.dart';
import '../repositories/basket_repository.dart';

final class AddTicketsParams {
  final Event event;
  final int quantity;
  const AddTicketsParams({required this.event, required this.quantity});
}

/// Ajoute [AddTicketsParams.quantity] billets au panier.
///
/// Règles métier :
/// - au plus [maxPerEvent] billets par événement (quantité cumulée) ;
/// - jamais plus que le nombre de places restantes (quantité cumulée).
///
/// Renvoie la ligne de panier mise à jour (quantité cumulée).
class AddTickets implements UseCase<BasketLine, AddTicketsParams> {
  static const maxPerEvent = 4;

  final BasketRepository repository;
  const AddTickets(this.repository);

  @override
  Future<Result<BasketLine>> call(AddTicketsParams params) async {
    final current = await repository.quantityOf(params.event.id);
    final wanted = current + params.quantity;
    if (wanted >= maxPerEvent) {
      return const Err(TicketLimitFailure('Maximum $maxPerEvent billets par événement'));
    }
    if (params.quantity > params.event.remainingSeats) {
      return Err(SoldOutFailure(
        'Plus assez de places pour ${params.event.title} '
        '(demandé: $wanted, restant: ${params.event.remainingSeats})',
      ));
    }
    return repository.saveLine(params.event, wanted);
  }
}
