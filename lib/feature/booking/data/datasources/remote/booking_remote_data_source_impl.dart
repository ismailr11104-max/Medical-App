import 'package:medical_app/core/constants/table_names.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/network/database_client.dart';
import 'package:medical_app/core/utils/date_formatter.dart';
import 'package:medical_app/feature/booking/data/datasources/remote/booking_remote_data_source.dart';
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
          'appointment_date': DateFormatter.toDateOnly(appointmentDate),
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

  @override
  Future<List<AppointmentModel>> getMyAppointments({
    required String patientId,
  }) async {
    try {
      final response = await _databaseClient.select(
        TableNames.appointments,
        columns: '''
          *,
          doctor:doctors(*)
        ''',
        filters: {'patient_id': patientId},
      );

      return response.map((json) => AppointmentModel.fromJson(json)).toList();
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to get appointments: ${e.toString()}');
    }
  }

  @override
  Future<AppointmentModel> cancelAppointment({
    required String appointmentId,
  }) async {
    try {
      final response = await _databaseClient.update(
        TableNames.appointments,
        id: appointmentId,
        data: {'status': 'canceled'},
      );

      return AppointmentModel.fromJson(response);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to cancel appointment: ${e.toString()}');
    }
  }
}
