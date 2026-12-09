import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/error_handler.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/doctors/data/datasources/doctor_remote_data_source.dart';
import 'package:medical_app/feature/doctors/data/model/doctor_model.dart';
import 'package:medical_app/feature/doctors/domain/entities/doctor_entity.dart';
import 'package:medical_app/feature/doctors/domain/repo/doctor_repository.dart';

class DoctorRepositoryImpl implements DoctorRepository {
  final DoctorRemoteDataSource _remoteDataSource;

  DoctorRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<DoctorEntity>>> getDoctors() async {
    try {
      final response = await _remoteDataSource.getDoctors();

      final doctors = response
          .map((json) => DoctorModel.fromJson(json))
          .toList();

      return Right(doctors);
    } catch (error) {
      final exception = ErrorHandler.handle(error);
      return Left(mapExceptionToFailure(exception));
    }
  }

  @override
  Future<Either<Failure, List<DoctorEntity>>> getDoctorsBySpecialty(
    String specialtyId,
  ) async {
    try {
      final response = await _remoteDataSource.getDoctorsBySpecialty(
        specialtyId,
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

  @override
  Future<Either<Failure, DoctorEntity>> getDoctorById(String doctorId) async {
    try {
      final response = await _remoteDataSource.getDoctorById(doctorId);

      if (response == null) {
        return const Left(ServerFailure('Doctor not found.'));
      }

      return Right(DoctorModel.fromJson(response));
    } catch (error) {
      final exception = ErrorHandler.handle(error);
      return Left(mapExceptionToFailure(exception));
    }
  }

  @override
  Future<Either<Failure, List<DoctorEntity>>> searchDoctors(
    String query,
  ) async {
    try {
      final response = await _remoteDataSource.searchDoctors(query: query);

      final doctors = response
          .map((json) => DoctorModel.fromJson(json))
          .toList();

      return Right(doctors);
    } catch (error) {
      final exception = ErrorHandler.handle(error);
      return Left(mapExceptionToFailure(exception));
    }
  }

  @override
  Future<Either<Failure, List<DoctorEntity>>> getTopRatedDoctors() async {
    try {
      final response = await _remoteDataSource.getTopRatedDoctors();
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
