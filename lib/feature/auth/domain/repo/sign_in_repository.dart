import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/failures.dart';

abstract class SignInRepository {
  Future<Either<Failure, UserEntity>> signIn({
    required String email,
    required String password,
  });
}
