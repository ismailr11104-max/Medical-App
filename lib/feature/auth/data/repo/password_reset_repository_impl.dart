import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/error_handler.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/auth/data/data_source/password_reset_data_source.dart';
import 'package:medical_app/feature/auth/domain/repo/password_reset_repository.dart';

class PasswordResetRepositoryImpl implements PasswordResetRepository {
  final PasswordResetDataSource _dataSource;

  PasswordResetRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, Unit>> sendResetOtp({required String email}) async {
    try {
      await _dataSource.sendResetOtp(email: email);
      return const Right(unit);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> verifyResetOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final user = await _dataSource.verifyResetOtp(email: email, otp: otp);
      return Right(user);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> updatePassword({
    required String newPassword,
  }) async {
    try {
      await _dataSource.updatePassword(newPassword: newPassword);
      return const Right(unit);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
