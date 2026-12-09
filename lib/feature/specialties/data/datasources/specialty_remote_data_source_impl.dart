import 'package:medical_app/core/constants/table_names.dart';
import 'package:medical_app/core/services/network/database_client.dart';
import 'package:medical_app/feature/specialties/data/datasources/specialty_remote_data_source.dart';

class SpecialtyRemoteDataSourceImpl implements SpecialtyRemoteDataSource {
  final DatabaseClient _databaseClient;

  SpecialtyRemoteDataSourceImpl(this._databaseClient);

  @override
  Future<List<Map<String, dynamic>>> getSpecialties() {
    return _databaseClient.select(
      TableNames.medicalSpecialties,
      columns: 'id, name, image_url',
    );
  }
}
