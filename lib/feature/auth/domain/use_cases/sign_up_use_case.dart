import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/auth/domain/repo/sign_up_repository.dart';

class SignUpUseCase {
  final SignUpRepository _repository;

  SignUpUseCase(this._repository);

  Future<Either<Failure, UserEntity>> call({
    required String name,
    required String email,
    required String password,
  }) {
    return _repository.signUp(name: name, email: email, password: password);
  }
}
