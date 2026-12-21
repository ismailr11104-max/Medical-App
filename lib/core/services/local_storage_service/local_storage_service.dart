abstract class LocalStorageService {
  Future<void> saveData({
    required String key,
    required List<Map<String, dynamic>> data,
  });

  Future<List<Map<String, dynamic>>?> getData(String key,);

  Future<void> removeData(String key);

  Future<void> clearAll();
}
