import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/exceptions.dart';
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
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (_) {
      return const Left(
        ServerFailure('Something went wrong. Please try again.'),
      );
    }
  }

  @override
  Either<Failure, String?> getCurrentUserId() {
    try {
      final userId = _dataSource.getCurrentUserId();
      return Right(userId);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (_) {
      return const Left(
        ServerFailure('Something went wrong. Please try again.'),
      );
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await _dataSource.signOut();
      return const Right(null);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (_) {
      return const Left(
        ServerFailure('Something went wrong. Please try again.'),
      );
    }
  }
}
