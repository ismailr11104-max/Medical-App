abstract class SearchDoctorsRemoteDataSource {
  Future<List<Map<String, dynamic>>> searchDoctors({required String query});
}
