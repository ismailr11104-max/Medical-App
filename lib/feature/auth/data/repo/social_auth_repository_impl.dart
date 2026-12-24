import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/error_handler.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/auth/data/data_source/social_auth_datasource.dart';
import 'package:medical_app/feature/auth/domain/repo/social_auth_repository.dart';

class SocialAuthRepositoryImpl implements SocialAuthRepository {
  final SocialAuthDatasource _dataSource;

  SocialAuthRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    try {
      final user = await _dataSource.signInWithGoogle();
      return Right(user);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> signInWithFacebook() async {
    try {
      await _dataSource.signInWithFacebook();
      return const Right(null);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
