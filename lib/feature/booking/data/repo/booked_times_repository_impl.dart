import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/booking/data/datasources/local/booked_times_local_data_source.dart';
import 'package:medical_app/feature/booking/data/datasources/remote/booked_times_remote_data_source.dart';
import 'package:medical_app/feature/booking/domain/repo/booked_times_repository.dart';

class BookedTimesRepositoryImpl implements BookedTimesRepository {
  final BookedTimesRemoteDataSource _remoteDataSource;
  final BookedTimesLocalDataSource _localDataSource;

  BookedTimesRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<Either<Failure, List<String>>> getBookedTimes({
    required String doctorId,
    required DateTime appointmentDate,
  }) async {
    try {
      final response = await _remoteDataSource.getBookedTimes(
        doctorId: doctorId,
        appointmentDate: appointmentDate,
      );

      try {
        await _localDataSource.cacheBookedTimes(
          doctorId: doctorId,
          appointmentDate: appointmentDate,
          bookedTimes: response,
        );
      } catch (e) {
        debugPrint('Failed to cache booked times: $e');
      }

      return Right(response);
    } on NetworkException catch (e) {
      try {
        final cachedTimes = await _localDataSource.getCachedBookedTimes(
          doctorId: doctorId,
          appointmentDate: appointmentDate,
        );

        if (cachedTimes != null) {
          return Right(cachedTimes);
        }
      } catch (e) {
        debugPrint('Failed to read booked times cache: $e');
      }

      return Left(NetworkFailure(e.message));
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
