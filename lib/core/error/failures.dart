import 'package:equatable/equatable.dart';
import 'package:medical_app/core/error/exceptions.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

class ParsingFailure extends Failure {
  const ParsingFailure(super.message);
}

Failure mapExceptionToFailure(AppException exception) {
  return switch (exception) {
    NetworkException() => NetworkFailure(exception.message),
    AuthException() => AuthFailure(exception.message),
    ValidationException() => ValidationFailure(exception.message),
    CacheException() => CacheFailure(exception.message),
    ServerException() => ServerFailure(exception.message),
    _ => ServerFailure(exception.message),
  };
}
