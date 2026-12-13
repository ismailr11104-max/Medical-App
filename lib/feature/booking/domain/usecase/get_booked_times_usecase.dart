import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/booking/domain/repo/booked_times_repository.dart';

class GetBookedTimesUseCase {
  final BookedTimesRepository _repository;

  GetBookedTimesUseCase(this._repository);

  Future<Either<Failure, List<String>>> call({
    required String doctorId,
    required DateTime appointmentDate,
  }) {
    return _repository.getBookedTimes(
      doctorId: doctorId,
      appointmentDate: appointmentDate,
    );
  }
}
