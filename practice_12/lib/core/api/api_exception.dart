/// Everything the data layer can throw. Sealed: a switch over it must cover
/// every case, so a new subclass does not compile until screens handle it.
sealed class ApiException implements Exception {
  const ApiException();
}

/// The phone has no route to the server (airplane mode, metro, timeout).
final class NoConnectionException extends ApiException {
  const NoConnectionException();

  @override
  String toString() => 'No connection';
}

/// 404.
final class NotFoundException extends ApiException {
  const NotFoundException();

  @override
  String toString() => 'Not found';
}

/// 401.
final class UnauthorizedException extends ApiException {
  const UnauthorizedException();

  @override
  String toString() => 'Not authorized';
}

/// The server answered, but not with success.
final class ServerException extends ApiException {
  const ServerException(this.statusCode);
  final int statusCode;

  @override
  String toString() => 'Server error $statusCode';
}

/// The body is not JSON, or not the shape we were promised.
final class BadResponseException extends ApiException {
  const BadResponseException(this.message);
  final String message;

  @override
  String toString() => 'Bad response: $message';
}

/// Fake login rejected the credentials.
final class AuthException extends ApiException {
  const AuthException(this.message);
  final String message;

  @override
  String toString() => message;
}
