abstract class SpecialtyDoctorsLocalDataSource {
  Future<void> cacheDoctors(
    String specialtyId,
    List<Map<String, dynamic>> doctors,
  );

  Future<List<Map<String, dynamic>>?> getCachedDoctors(String specialtyId);
}
