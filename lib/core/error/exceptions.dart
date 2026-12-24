abstract class AppException implements Exception {
  final String message;
  final String? code;

  const AppException(this.message, [this.code]);

  @override
  String toString() =>
      'AppException: $message${code != null ? ' (Code: $code)' : ''}';
}

class NetworkException extends AppException {
  const NetworkException([
    String message = 'No internet connection. Please check your network.',
  ]) : super(message, 'network_error');
}

class AuthException extends AppException {
  const AuthException(super.message, [super.code]);
}

class ServerException extends AppException {
  const ServerException([
    super.message = 'Something went wrong on our server. Please try again.',
    super.code,
  ]);
}

class CacheException extends AppException {
  const CacheException([
    super.message = 'Failed to access local data.',
    super.code,
  ]);
}

class ValidationException extends AppException {
  const ValidationException(super.message, [super.code]);
}
