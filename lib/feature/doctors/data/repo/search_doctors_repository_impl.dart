import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';
import 'package:medical_app/core/error/error_handler.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/core/models/doctor_model.dart';
import 'package:medical_app/feature/doctors/data/datasources/remote/search_doctors_remote_data_source.dart';
import 'package:medical_app/feature/doctors/domain/repo/search_doctors_repository.dart';

class SearchDoctorsRepositoryImpl implements SearchDoctorsRepository {
  final SearchDoctorsRemoteDataSource _remoteDataSource;

  SearchDoctorsRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<DoctorEntity>>> searchDoctors(
    String query,
  ) async {
    if (query.trim().isEmpty) {
      return const Right([]);
    }

    try {
      final response = await _remoteDataSource.searchDoctors(
        query: query.trim(),
      );

      final doctors = response
          .map((json) => DoctorModel.fromJson(json))
          .toList();

      return Right(doctors);
    } catch (error) {
      final exception = ErrorHandler.handle(error);
      return Left(mapExceptionToFailure(exception));
    }
  }
}
