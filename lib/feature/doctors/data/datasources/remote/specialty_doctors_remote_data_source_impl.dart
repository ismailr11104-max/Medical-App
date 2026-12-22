import 'package:medical_app/core/constants/table_names.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/network/database_client.dart';
import 'package:medical_app/feature/doctors/data/datasources/remote/specialty_doctors_remote_data_source.dart';

class SpecialtyDoctorsRemoteDataSourceImpl
    implements SpecialtyDoctorsRemoteDataSource {
  final DatabaseClient _databaseClient;

  SpecialtyDoctorsRemoteDataSourceImpl(this._databaseClient);

  @override
  Future<List<Map<String, dynamic>>> getDoctorsBySpecialty(
    String specialtyId,
  ) async {
    try {
      return await _databaseClient.select(
        TableNames.doctors,
        columns: '*, specialty:medical_specialties(name)',
        filters: {'specialty_id': specialtyId},
      );
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        'Failed to get doctors by specialty: ${e.toString()}',
      );
    }
  }
}
