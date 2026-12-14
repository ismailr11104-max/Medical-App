import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/booking/domain/entities/appointment_entity.dart';
import 'package:medical_app/feature/booking/domain/repo/booking_repository.dart';

class GetMyAppointmentsUseCase {
  final BookingRepository _repository;

  GetMyAppointmentsUseCase(this._repository);

  Future<Either<Failure, List<AppointmentEntity>>> call({
    required String patientId,
  }) {
    return _repository.getMyAppointments(patientId: patientId);
  }
}
