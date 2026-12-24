import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/error_handler.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_up_data_source.dart';
import 'package:medical_app/feature/auth/domain/repo/sign_up_repository.dart';

class SignUpRepositoryImpl implements SignUpRepository {
  final SignUpDataSource _dataSource;

  SignUpRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, UserEntity>> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final user = await _dataSource.signUp(
        name: name,
        email: email,
        password: password,
      );
      return Right(user);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
