abstract class DatabaseClient {
  Future<List<Map<String, dynamic>>> select(
    String table, {
    String columns = '*',
  });
}
