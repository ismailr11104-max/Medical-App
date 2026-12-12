import 'package:medical_app/core/constants/table_names.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/models/doctor_model.dart';
import 'package:medical_app/core/services/network/database_client.dart';
import 'doctor_details_remote_data_source.dart';

class DoctorDetailsRemoteDataSourceImpl
    implements DoctorDetailsRemoteDataSource {
  final DatabaseClient _databaseClient;

  DoctorDetailsRemoteDataSourceImpl(this._databaseClient);

  @override
  Future<DoctorModel> getDoctorDetails(String doctorId) async {
    try {
      final response = await _databaseClient.selectById(
        TableNames.doctors,
        id: doctorId,
        columns: '*, specialty:medical_specialties(name)',
      );

      if (response == null) {
        throw ServerException('Doctor not found');
      }

      return DoctorModel.fromJson(response);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to get doctor details: ${e.toString()}');
    }
  }
}
