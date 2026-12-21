import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/booking/domain/entities/appointment_entity.dart';

abstract class BookingRepository {
  Future<Either<Failure, AppointmentEntity>> createAppointment({
    required String doctorId,
    required String patientId,
    required DateTime appointmentDate,
    required String appointmentTime,
  });

  Future<Either<Failure, List<AppointmentEntity>>> getMyAppointments({
    required String patientId,
  });

  Future<Either<Failure, AppointmentEntity>> cancelAppointment({
    required String appointmentId,
  });
}
