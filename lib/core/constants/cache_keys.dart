abstract final class CacheKeys {
  static const String specialties = 'medical_specialties';
  static const String doctors = 'doctors';
  static const String topRatedDoctors = 'top_rated_doctors';

  static String doctorsBySpecialty(String specialtyId) {
    return 'doctors_specialty_$specialtyId';
  }

  static const String appointments = 'appointments';
  static const String conversations = 'conversations';
  static const String messages = 'messages';
  static const String specialtyDoctors = 'specialty_doctors';
  static const String doctorDetails = 'doctor_details';
  static const String searchDoctors = 'search_doctors';
}
