import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/auth/domain/repo/password_reset_repository.dart';

class SendResetOtpUseCase {
  final PasswordResetRepository _repository;

  SendResetOtpUseCase(this._repository);

  Future<Either<Failure, Unit>> call({required String email}) {
    return _repository.sendResetOtp(email: email);
  }
}
