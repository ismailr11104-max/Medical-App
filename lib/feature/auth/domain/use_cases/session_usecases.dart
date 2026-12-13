import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/auth/domain/repo/session_repository.dart';

class GetCurrentUserUseCase {
  final SessionRepository _repository;

  GetCurrentUserUseCase(this._repository);

  Either<Failure, UserEntity?> call() {
    return _repository.getCurrentUser();
  }
}

class GetCurrentUserIdUseCase {
  final SessionRepository _repository;

  GetCurrentUserIdUseCase(this._repository);

  Either<Failure, String?> call() {
    return _repository.getCurrentUserId();
  }
}

class SignOutUseCase {
  final SessionRepository _repository;

  SignOutUseCase(this._repository);

  Future<Either<Failure, void>> call() {
    return _repository.signOut();
  }
}
