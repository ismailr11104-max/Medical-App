import 'package:medical_app/core/services/network/database_client.dart';
import 'package:medical_app/feature/profile/data/datasource/profile_remote_data_source.dart';

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final DatabaseClient _databaseClient;

  ProfileRemoteDataSourceImpl(this._databaseClient);

  @override
  Future<Map<String, dynamic>?> getProfile(String userId) async {
    return await _databaseClient.selectById('profiles', id: userId);
  }

  @override
  Future<Map<String, dynamic>> updateProfile({
    required String userId,
    required Map<String, dynamic> data,
  }) async {
    return await _databaseClient.update('profiles', id: userId, data: data);
  }
}
