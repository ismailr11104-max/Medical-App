import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:medical_app/core/error/error_handler.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/core/repositories/base_repository.dart';
import 'package:medical_app/feature/specialties/data/datasources/specialty_local_data_source.dart';
import 'package:medical_app/feature/specialties/data/datasources/specialty_remote_data_source.dart';
import 'package:medical_app/feature/specialties/data/model/specialty_model.dart';
import 'package:medical_app/feature/specialties/domain/entities/specialty_entity.dart';
import 'package:medical_app/feature/specialties/domain/repo/specialty_repository.dart';

class SpecialtyRepositoryImpl extends BaseRepository<List<SpecialtyEntity>>
    implements SpecialtyRepository {
  final SpecialtyRemoteDataSource _remoteDataSource;
  final SpecialtyLocalDataSource _localDataSource;

  bool _isRefreshing = false;

  SpecialtyRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Stream<List<SpecialtyEntity>> watchSpecialties() {
    return watch();
  }

  @override
  Future<Either<Failure, List<SpecialtyEntity>>> getSpecialties() async {
    try {
      final cachedData = await _localDataSource.getCachedSpecialties();

      if (cachedData != null) {
        final specialties = cachedData
            .map((json) => SpecialtyModel.fromJson(json))
            .toList();

        emit(specialties);

        unawaited(_refreshSpecialties());

        return Right(specialties);
      }

      final specialties = await _fetchAndCacheSpecialties();

      return Right(specialties);
    } catch (error) {
      final exception = ErrorHandler.handle(error);
      return Left(mapExceptionToFailure(exception));
    }
  }

  Future<void> _refreshSpecialties() async {
    if (_isRefreshing) return;

    _isRefreshing = true;

    try {
      await _fetchAndCacheSpecialties();
    } catch (error) {
      debugPrint('Failed to refresh specialties: $error');
    } finally {
      _isRefreshing = false;
    }
  }

  Future<List<SpecialtyEntity>> _fetchAndCacheSpecialties() async {
    final response = await _remoteDataSource.getSpecialties();

    final specialties = response
        .map((json) => SpecialtyModel.fromJson(json))
        .toList();

    await _localDataSource.cacheSpecialties(
      specialties.map((specialty) => specialty.toJson()).toList(),
    );
    emit(specialties);
    return specialties;
  }
}
