import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/booking/domain/entities/appointment_entity.dart';
import 'package:medical_app/feature/booking/domain/repo/booking_repository.dart';

class CancelAppointmentUseCase {
  final BookingRepository _repository;

  CancelAppointmentUseCase(this._repository);

  Future<Either<Failure, AppointmentEntity>> call({
    required String appointmentId,
  }) {
    return _repository.cancelAppointment(appointmentId: appointmentId);
  }
}
