import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/auth/domain/repo/sign_in_repository.dart';

class SignInUseCase {
  final SignInRepository _repository;

  SignInUseCase(this._repository);
  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
  }) {
    return _repository.signIn(email: email, password: password);
  }
}
