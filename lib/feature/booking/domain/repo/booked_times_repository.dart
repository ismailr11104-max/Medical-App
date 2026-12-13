import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';

abstract class BookedTimesRepository {
  Future<Either<Failure, List<String>>> getBookedTimes({
    required String doctorId,
    required DateTime appointmentDate,
  });
}
