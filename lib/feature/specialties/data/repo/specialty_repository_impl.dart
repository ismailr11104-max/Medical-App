import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/error_handler.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/specialties/data/datasources/specialty_remote_data_source.dart';
import 'package:medical_app/feature/specialties/data/model/specialty_model.dart';
import 'package:medical_app/feature/specialties/domain/entities/specialty_entity.dart';
import 'package:medical_app/feature/specialties/domain/repo/specialty_repository.dart';

class SpecialtyRepositoryImpl implements SpecialtyRepository {
  final SpecialtyRemoteDataSource _remoteDataSource;

  SpecialtyRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<SpecialtyEntity>>> getSpecialties() async {
    try {
      final response = await _remoteDataSource.getSpecialties();

      final specialties = response
          .map((json) => SpecialtyModel.fromJson(json))
          .toList();

      return Right(specialties);
    } catch (error) {
      final exception = ErrorHandler.handle(error);
      return Left(mapExceptionToFailure(exception));
    }
  }
}
