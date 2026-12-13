import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/booking/domain/entities/appointment_entity.dart';
import 'package:medical_app/feature/booking/domain/repo/booking_repository.dart';

class CreateAppointmentUseCase {
  final BookingRepository _repository;

  CreateAppointmentUseCase(this._repository);

  Future<Either<Failure, AppointmentEntity>> call({
    required String doctorId,
    required String patientId,
    required DateTime appointmentDate,
    required String appointmentTime,
  }) {
    return _repository.createAppointment(
      doctorId: doctorId,
      patientId: patientId,
      appointmentDate: appointmentDate,
      appointmentTime: appointmentTime,
    );
  }
}
