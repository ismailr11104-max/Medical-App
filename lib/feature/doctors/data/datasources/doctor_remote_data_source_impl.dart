import 'package:medical_app/core/constants/table_names.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/network/database_client.dart';
import 'package:medical_app/feature/doctors/data/datasources/doctor_remote_data_source.dart';

class DoctorRemoteDataSourceImpl implements DoctorRemoteDataSource {
  final DatabaseClient _databaseClient;

  DoctorRemoteDataSourceImpl(this._databaseClient);

  @override
  Future<List<Map<String, dynamic>>> getDoctors() async {
    try {
      return await _databaseClient.select(
        TableNames.doctors,
        columns: '*, specialty:medical_specialties(name)',
      );
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to get doctors: ${e.toString()}');
    }
  }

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

  @override
  Future<Map<String, dynamic>?> getDoctorById(String doctorId) async {
    try {
      return await _databaseClient.selectById(
        TableNames.doctors,
        id: doctorId,
        columns: '*, specialty:medical_specialties(name)',
      );
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to get doctor: ${e.toString()}');
    }
  }

  @override
  Future<List<Map<String, dynamic>>> searchDoctors({
    required String query,
  }) async {
    try {
      return await _databaseClient.search(
        TableNames.doctors,
        column: 'full_name',
        query: query,
        columns: '*, specialty:medical_specialties(name)',
      );
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to search doctors: ${e.toString()}');
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getTopRatedDoctors() async {
    try {
      return await _databaseClient.selectTopRated(
        TableNames.doctors,
        columns: '*, specialty:medical_specialties(name)',
        limit: 10,
      );
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to get top rated doctors: ${e.toString()}');
    }
  }
}
