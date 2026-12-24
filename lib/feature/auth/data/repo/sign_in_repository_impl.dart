import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/error_handler.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_in_data_source.dart';
import 'package:medical_app/feature/auth/domain/repo/sign_in_repository.dart';

class SignInRepositoryImpl implements SignInRepository {
  final SignInDataSource _dataSource;

  SignInRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, UserEntity>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _dataSource.signIn(email: email, password: password);
      return Right(user);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
