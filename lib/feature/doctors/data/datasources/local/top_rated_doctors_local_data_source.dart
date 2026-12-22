abstract class TopRatedDoctorsLocalDataSource {
  Future<void> cacheTopRatedDoctors(List<Map<String, dynamic>> doctors);

  Future<List<Map<String, dynamic>>?> getCachedTopRatedDoctors();
}
