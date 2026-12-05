import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/auth/domain/repo/password_reset_repository.dart';

class VerifyResetOtpUseCase {
  final PasswordResetRepository _repository;

  VerifyResetOtpUseCase(this._repository);

  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String otp,
  }) {
    return _repository.verifyResetOtp(email: email, otp: otp);
  }
}
