abstract class BookedTimesRemoteDataSource {
  Future<List<String>> getBookedTimes({
    required String doctorId,
    required DateTime appointmentDate,
  });
}
