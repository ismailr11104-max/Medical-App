import 'package:medical_app/core/services/network/database_client.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DatabaseClientImpl implements DatabaseClient {
  final SupabaseClient _client;

  DatabaseClientImpl(this._client);

  @override
  Future<List<Map<String, dynamic>>> select(
    String table, {
    String columns = '*',
  }) async {
    final response = await _client.from(table).select(columns);
    return List<Map<String, dynamic>>.from(response);
  }
}
