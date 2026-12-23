abstract class ConversationsLocalDataSource {
  Future<void> cacheConversations(
    String patientId,
    List<Map<String, dynamic>> conversations,
  );

  Future<List<Map<String, dynamic>>?> getCachedConversations(String patientId);
}
