import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';
import 'package:medical_app/core/error/error_handler.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/core/models/doctor_model.dart';
import 'package:medical_app/core/repositories/base_repository.dart';
import 'package:medical_app/feature/doctors/data/datasources/local/specialty_doctors_local_data_source.dart';
import 'package:medical_app/feature/doctors/data/datasources/remote/specialty_doctors_remote_data_source.dart';
import 'package:medical_app/feature/doctors/domain/repo/specialty_doctors_repository.dart';

class SpecialtyDoctorsRepositoryImpl extends BaseRepository<List<DoctorEntity>>
    implements SpecialtyDoctorsRepository {
  final SpecialtyDoctorsRemoteDataSource _remoteDataSource;
  final SpecialtyDoctorsLocalDataSource _localDataSource;

  final Set<String> _refreshingSpecialties = {};

  SpecialtyDoctorsRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Stream<List<DoctorEntity>> watchDoctors() => watch();

  @override
  Future<Either<Failure, List<DoctorEntity>>> getDoctorsBySpecialty(
    String specialtyId,
  ) async {
    try {
      final cachedData = await _localDataSource.getCachedDoctors(specialtyId);

      if (cachedData != null) {
        final doctors = cachedData
            .map((json) => DoctorModel.fromJson(json))
            .toList();

        emit(doctors);
        unawaited(refreshDoctorsBySpecialty(specialtyId));

        return Right(doctors);
      }
    } catch (error) {
      debugPrint('Failed to read/parse specialty doctors cache: $error');
    }

    return refreshDoctorsBySpecialty(specialtyId);
  }

  @override
  Future<Either<Failure, List<DoctorEntity>>> refreshDoctorsBySpecialty(
    String specialtyId,
  ) async {
    if (!_refreshingSpecialties.add(specialtyId)) {
      return Left(
        ServerFailure('Specialty doctors refresh is already running.'),
      );
    }

    try {
      final response = await _remoteDataSource.getDoctorsBySpecialty(
        specialtyId,
      );

      final doctors = response
          .map((json) => DoctorModel.fromJson(json))
          .toList();

      try {
        await _localDataSource.cacheDoctors(
          specialtyId,
          doctors.map((doctor) => doctor.toJson()).toList(),
        );
      } catch (error) {
        debugPrint('Failed to cache specialty doctors: $error');
      }

      emit(doctors);

      return Right(doctors);
    } catch (error) {
      final exception = ErrorHandler.handle(error);
      return Left(mapExceptionToFailure(exception));
    } finally {
      _refreshingSpecialties.remove(specialtyId);
    }
  }
}
