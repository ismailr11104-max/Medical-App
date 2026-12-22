import 'package:medical_app/core/constants/table_names.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/network/database_client.dart';
import 'package:medical_app/feature/doctors/data/datasources/remote/top_rated_doctors_remote_data_source.dart';

class TopRatedDoctorsRemoteDataSourceImpl
    implements TopRatedDoctorsRemoteDataSource {
  final DatabaseClient _databaseClient;

  TopRatedDoctorsRemoteDataSourceImpl(this._databaseClient);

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
