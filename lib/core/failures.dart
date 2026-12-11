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

final class OutOfStockFailure extends Failure {
  const OutOfStockFailure(super.message);
}

final class EmptyCartFailure extends Failure {
  const EmptyCartFailure() : super('Le panier est vide');
}
