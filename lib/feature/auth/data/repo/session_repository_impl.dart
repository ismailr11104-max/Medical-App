import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/error_handler.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/auth/data/data_source/session_data_source.dart';
import 'package:medical_app/feature/auth/domain/repo/session_repository.dart';

class SessionRepositoryImpl implements SessionRepository {
  final SessionDataSource _dataSource;

  SessionRepositoryImpl(this._dataSource);

  @override
  Either<Failure, UserEntity?> getCurrentUser() {
    try {
      final user = _dataSource.getCurrentUser();
      return Right(user);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Either<Failure, String?> getCurrentUserId() {
    try {
      final userId = _dataSource.getCurrentUserId();
      return Right(userId);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    try {
      await _dataSource.signOut();
      return const Right(unit);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
