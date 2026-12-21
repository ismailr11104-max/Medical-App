abstract class SpecialtyLocalDataSource {
  Future<void> cacheSpecialties(List<Map<String, dynamic>> specialties);

  Future<List<Map<String, dynamic>>?> getCachedSpecialties();
}
