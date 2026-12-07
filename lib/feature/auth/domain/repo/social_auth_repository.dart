import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/failures.dart';

abstract class SocialAuthRepository {
  Future<Either<Failure, UserEntity>> signInWithGoogle();

  Future<Either<Failure, void>> signInWithFacebook();
}
