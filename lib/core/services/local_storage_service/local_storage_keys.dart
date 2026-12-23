abstract final class LocalStorageKeys {
  static const String specialties = 'specialties';
  static const String doctors = 'doctors';

  static String appointments(String userId) => 'appointments_$userId';

  static String conversations(String userId) => 'conversations_$userId';

  static String messages(String conversationId) => 'messages_$conversationId';

  static String bookedTimes(String doctorId, String dateOnly) =>
      'booked_times_${doctorId}_$dateOnly';
}
