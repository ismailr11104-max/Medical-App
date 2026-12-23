abstract class BookingLocalDataSource {
  Future<void> cacheAppointments(
    String patientId,
    List<Map<String, dynamic>> appointments,
  );

  Future<List<Map<String, dynamic>>?> getCachedAppointments(String patientId);
}
