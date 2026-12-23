import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/local_storage_service/local_storage_keys.dart';
import 'package:medical_app/core/services/local_storage_service/local_storage_service.dart';
import 'package:medical_app/feature/chat/data/data_sources/local/conversations_local_data_source.dart';

class ConversationsLocalDataSourceImpl implements ConversationsLocalDataSource {
  final LocalStorageService _localStorageService;

  ConversationsLocalDataSourceImpl(this._localStorageService);

  @override
  Future<void> cacheConversations(
    String patientId,
    List<Map<String, dynamic>> conversations,
  ) async {
    try {
      await _localStorageService.saveData(
        key: LocalStorageKeys.conversations(patientId),
        data: conversations,
      );
    } catch (e) {
      throw CacheException('Failed to cache conversations: ${e.toString()}');
    }
  }

  @override
  Future<List<Map<String, dynamic>>?> getCachedConversations(
    String patientId,
  ) async {
    try {
      return await _localStorageService.getData(
        LocalStorageKeys.conversations(patientId),
      );
    } catch (e) {
      throw CacheException(
        'Failed to get cached conversations: ${e.toString()}',
      );
    }
  }
}
