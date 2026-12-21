import 'package:intl/intl.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/network/database_client.dart';
import 'package:medical_app/core/utils/date_formatter.dart';

import 'booked_times_remote_data_source.dart';

class BookedTimesRemoteDataSourceImpl implements BookedTimesRemoteDataSource {
  final DatabaseClient _databaseClient;

  BookedTimesRemoteDataSourceImpl(this._databaseClient);

  @override
  Future<List<String>> getBookedTimes({
    required String doctorId,
    required DateTime appointmentDate,
  }) async {
    try {
      final response = await _databaseClient.rpc(
        'get_booked_times',
        params: {
          'p_doctor_id': doctorId,
          'p_appointment_date': DateFormatter.toDateOnly(appointmentDate),
        },
      );

      return response.map((appointment) {
        final time = appointment['appointment_time'].toString();

        final parsedTime = DateFormat(time.length == 5 ? 'HH:mm' : 'HH:mm:ss')
            .parse(time);

        return DateFormat('hh:mm a').format(parsedTime);
        return DateFormat('hh:mm a').format(
          DateFormat(time.length == 5 ? 'HH:mm' : 'HH:mm:ss').parse(time),
        );
      }).toList();
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to get booked times: ${e.toString()}');
    }
  }
}
