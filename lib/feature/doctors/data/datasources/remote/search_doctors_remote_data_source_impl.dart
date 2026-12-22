import 'package:medical_app/core/constants/table_names.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/network/database_client.dart';
import 'package:medical_app/feature/doctors/data/datasources/remote/search_doctors_remote_data_source.dart';

class SearchDoctorsRemoteDataSourceImpl
    implements SearchDoctorsRemoteDataSource {
  final DatabaseClient _databaseClient;

  SearchDoctorsRemoteDataSourceImpl(this._databaseClient);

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
}
