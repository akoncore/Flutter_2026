/// The phone has no route to the server (airplane mode, metro, timeout).
class NoConnectionException implements Exception {
  const NoConnectionException();

  @override
  String toString() => 'No connection';
}

/// The server answered, but not with success.
class ServerException implements Exception {
  const ServerException(this.statusCode);
  final int statusCode;

  @override
  String toString() => 'Server error $statusCode';
}

/// Fake login rejected the credentials.
class AuthException implements Exception {
  const AuthException(this.message);
  final String message;

  @override
  String toString() => message;
}
