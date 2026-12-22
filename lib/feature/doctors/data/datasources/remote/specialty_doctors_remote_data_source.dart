abstract class SpecialtyDoctorsRemoteDataSource {
  Future<List<Map<String, dynamic>>> getDoctorsBySpecialty(String specialtyId);
}
