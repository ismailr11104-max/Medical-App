abstract class MessagesLocalDataSource {
  Future<void> cacheMessages(
    String conversationId,
    List<Map<String, dynamic>> messages,
  );

  Future<List<Map<String, dynamic>>?> getCachedMessages(String conversationId);

  Future<void> appendMessage(
    String conversationId,
    Map<String, dynamic> message,
  );
}
