import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/booking/data/datasources/booked_times_remote_data_source.dart';
import 'package:medical_app/feature/booking/domain/repo/booked_times_repository.dart';

class BookedTimesRepositoryImpl implements BookedTimesRepository {
  final BookedTimesRemoteDataSource _remoteDataSource;

  BookedTimesRepositoryImpl(this._remoteDataSource);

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

      return Right(response);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
