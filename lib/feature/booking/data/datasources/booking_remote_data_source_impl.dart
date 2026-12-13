import 'package:medical_app/core/constants/table_names.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/network/database_client.dart';
import 'package:medical_app/feature/booking/data/datasources/booking_remote_data_source.dart';
import 'package:medical_app/feature/booking/data/model/appointment_model.dart';

class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  final DatabaseClient _databaseClient;

  BookingRemoteDataSourceImpl(this._databaseClient);

  @override
  Future<AppointmentModel> createAppointment({
    required String doctorId,
    required String patientId,
    required DateTime appointmentDate,
    required String appointmentTime,
  }) async {
    try {
      final response = await _databaseClient.insert(
        TableNames.appointments,
        data: {
          'doctor_id': doctorId,
          'patient_id': patientId,
          'appointment_date':
              '${appointmentDate.year.toString().padLeft(4, '0')}-'
              '${appointmentDate.month.toString().padLeft(2, '0')}-'
              '${appointmentDate.day.toString().padLeft(2, '0')}',
          'appointment_time': appointmentTime,
          'status': 'pending',
        },
      );

      return AppointmentModel.fromJson(response);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to create appointment: ${e.toString()}');
    }
  }
}
