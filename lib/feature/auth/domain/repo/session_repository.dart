import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/failures.dart';

abstract class SessionRepository {
  Either<Failure, UserEntity?> getCurrentUser();

  Either<Failure, String?> getCurrentUserId();

  Future<Either<Failure, Unit>> signOut();
}
