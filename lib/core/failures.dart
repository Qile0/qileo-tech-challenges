import 'package:equatable/equatable.dart';

/// Erreurs exposées au domaine et à la présentation.
sealed class Failure extends Equatable {
  const Failure(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

/// Changement de statut interdit par les règles métier.
class InvalidTransitionFailure extends Failure {
  const InvalidTransitionFailure(super.message);
}
