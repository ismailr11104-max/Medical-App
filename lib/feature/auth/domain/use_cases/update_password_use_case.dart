import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/auth/domain/repo/password_reset_repository.dart';

class UpdatePasswordUseCase {
  final PasswordResetRepository _repository;

  UpdatePasswordUseCase(this._repository);

  Future<Either<Failure, Unit>> call({required String newPassword}) {
    return _repository.updatePassword(newPassword: newPassword);
  }
}
