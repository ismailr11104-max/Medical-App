import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/local_storage_service/local_storage_keys.dart';
import 'package:medical_app/core/services/local_storage_service/local_storage_service.dart';
import 'package:medical_app/feature/chat/data/data_sources/local/messages_local_data_source.dart';

class MessagesLocalDataSourceImpl implements MessagesLocalDataSource {
  final LocalStorageService _localStorageService;

  MessagesLocalDataSourceImpl(this._localStorageService);

  @override
  Future<void> cacheMessages(
    String conversationId,
    List<Map<String, dynamic>> messages,
  ) async {
    try {
      await _localStorageService.saveData(
        key: LocalStorageKeys.messages(conversationId),
        data: messages,
      );
    } catch (e) {
      throw CacheException('Failed to cache messages: $e');
    }
  }

  @override
  Future<List<Map<String, dynamic>>?> getCachedMessages(
    String conversationId,
  ) async {
    try {
      return await _localStorageService.getData(
        LocalStorageKeys.messages(conversationId),
      );
    } catch (e) {
      throw CacheException('Failed to get cached messages: $e');
    }
  }

  @override
  Future<void> appendMessage(
    String conversationId,
    Map<String, dynamic> message,
  ) async {
    try {
      final cachedMessages = await getCachedMessages(conversationId) ?? [];

      final messageId = message['id'];

      final exists = cachedMessages.any((item) => item['id'] == messageId);

      if (exists) return;
      final updatedMessages = [...cachedMessages, message];
      await cacheMessages(conversationId, updatedMessages);
    } catch (e) {
      throw CacheException('Failed to append message: $e');
    }
  }
}
