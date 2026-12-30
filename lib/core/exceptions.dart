/// Erreurs levées par la couche data (appels API).
class ServerException implements Exception {
  const ServerException(this.message);
  final String message;
}

class NotFoundException implements Exception {
  const NotFoundException(this.message);
  final String message;
}
