import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

final class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

final class SoldOutFailure extends Failure {
  const SoldOutFailure(super.message);
}

final class TicketLimitFailure extends Failure {
  const TicketLimitFailure(super.message);
}

final class EmptyBasketFailure extends Failure {
  const EmptyBasketFailure() : super('Le panier est vide');
}
