import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';
import 'package:medical_app/core/error/error_handler.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/core/models/doctor_model.dart';
import 'package:medical_app/core/repositories/base_repository.dart';
import 'package:medical_app/feature/doctors/data/datasources/local/top_rated_doctors_local_data_source.dart';
import 'package:medical_app/feature/doctors/data/datasources/remote/top_rated_doctors_remote_data_source.dart';
import 'package:medical_app/feature/doctors/domain/repo/top_rated_doctors_repository.dart';

class TopRatedDoctorsRepositoryImpl extends BaseRepository<List<DoctorEntity>>
    implements TopRatedDoctorsRepository {
  final TopRatedDoctorsRemoteDataSource _remoteDataSource;
  final TopRatedDoctorsLocalDataSource _localDataSource;

  bool _isRefreshing = false;

  TopRatedDoctorsRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Stream<List<DoctorEntity>> watchTopRatedDoctors() => watch();

  @override
  Future<Either<Failure, List<DoctorEntity>>> getTopRatedDoctors() async {
    try {
      final cachedData = await _localDataSource.getCachedTopRatedDoctors();

      if (cachedData != null) {
        final doctors = cachedData
            .map((json) => DoctorModel.fromJson(json))
            .toList();

        emit(doctors);
        unawaited(refreshTopRatedDoctors());

        return Right(doctors);
      }

      return refreshTopRatedDoctors();
    } catch (error) {
      debugPrint('Cache read error: $error');

      return refreshTopRatedDoctors();
    }
  }

  @override
  Future<Either<Failure, List<DoctorEntity>>> refreshTopRatedDoctors() async {
    if (_isRefreshing) {
      return const Left(
        ServerFailure('Top rated doctors refresh is already running.'),
      );
    }

    _isRefreshing = true;

    try {
      final response = await _remoteDataSource.getTopRatedDoctors();

      final doctors = response
          .map((json) => DoctorModel.fromJson(json))
          .toList();

      try {
        await _localDataSource.cacheTopRatedDoctors(
          doctors.map((doctor) => doctor.toJson()).toList(),
        );
      } catch (error) {
        debugPrint('Cache write error: $error');
      }

      emit(doctors);

      return Right(doctors);
    } catch (error) {
      final exception = ErrorHandler.handle(error);
      return Left(mapExceptionToFailure(exception));
    } finally {
      _isRefreshing = false;
    }
  }
}
