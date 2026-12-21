abstract class DatabaseClient {
  Future<List<Map<String, dynamic>>> select(
    String table, {
    String columns = '*',
    Map<String, dynamic> filters = const {},
    String? orderBy,
    bool ascending = true,
  });

  Future<Map<String, dynamic>?> selectById(
    String table, {
    required Object id,
    String idColumn = 'id',
    String columns = '*',
  });

  Future<List<Map<String, dynamic>>> search(
    String table, {
    required String column,
    required String query,
    String columns = '*',
  });

  Future<List<Map<String, dynamic>>> selectTopRated(
    String table, {
    String columns = '*',
    int limit = 10,
  });

  Future<Map<String, dynamic>> insert(
    String table, {
    required Map<String, dynamic> data,
  });

  Future<List<Map<String, dynamic>>> rpc(
    String functionName, {
    Map<String, dynamic> params = const {},
  });

  Future<Map<String, dynamic>> update(
    String table, {
    required Object id,
    String idColumn = 'id',
    required Map<String, dynamic> data,
  });
}
