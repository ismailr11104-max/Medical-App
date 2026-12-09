abstract class DoctorRemoteDataSource {
  Future<List<Map<String, dynamic>>> getDoctors();

  Future<List<Map<String, dynamic>>> getDoctorsBySpecialty(String specialtyId);

  Future<Map<String, dynamic>?> getDoctorById(String doctorId);

  Future<List<Map<String, dynamic>>> searchDoctors({required String query});
  Future<List<Map<String, dynamic>>> getTopRatedDoctors();
}
