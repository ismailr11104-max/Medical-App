abstract class ProfileRemoteDataSource {
  Future<Map<String, dynamic>?> getProfile(String userId);

  Future<Map<String, dynamic>> updateProfile({
    required String userId,
    required Map<String, dynamic> data,
  });
}
