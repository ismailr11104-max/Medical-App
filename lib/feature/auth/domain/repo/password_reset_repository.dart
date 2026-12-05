import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/failures.dart';

abstract class PasswordResetRepository {
  Future<Either<Failure, Unit>> sendResetOtp({required String email});

  Future<Either<Failure, UserEntity>> verifyResetOtp({
    required String email,
    required String otp,
  });

  Future<Either<Failure, Unit>> updatePassword({required String newPassword});
}
