import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/auth/domain/repo/social_auth_repository.dart';

class SocialAuthUsecase {
  final SocialAuthRepository _repository;

  SocialAuthUsecase(this._repository);

  Future<Either<Failure, UserEntity>> signInWithGoogle() {
    return _repository.signInWithGoogle();
  }

  Future<Either<Failure, void>> signInWithFacebook() {
    return _repository.signInWithFacebook();
  }
}
