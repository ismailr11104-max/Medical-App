abstract class BookedTimesLocalDataSource {
  Future<void> cacheBookedTimes({
    required String doctorId,
    required DateTime appointmentDate,
    required List<String> bookedTimes,
  });

  Future<List<String>?> getCachedBookedTimes({
    required String doctorId,
    required DateTime appointmentDate,
  });
}
