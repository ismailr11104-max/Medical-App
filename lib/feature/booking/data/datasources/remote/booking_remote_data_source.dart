import 'package:medical_app/feature/booking/data/model/appointment_model.dart';

abstract class BookingRemoteDataSource {
  Future<AppointmentModel> createAppointment({
    required String doctorId,
    required String patientId,
    required DateTime appointmentDate,
    required String appointmentTime,
  });

  Future<List<AppointmentModel>> getMyAppointments({required String patientId});

  Future<AppointmentModel> cancelAppointment({required String appointmentId});
}
