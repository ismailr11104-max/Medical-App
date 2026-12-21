import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/network/database_client.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DatabaseClientImpl implements DatabaseClient {
  final SupabaseClient _client;

  DatabaseClientImpl(this._client);

  @override
  Future<List<Map<String, dynamic>>> select(
    String table, {
    String columns = '*',
    Map<String, dynamic> filters = const {},
    String? orderBy,
    bool ascending = true,
  }) async {
    dynamic request = _client.from(table).select(columns);

    if (filters.isNotEmpty) {
      filters.forEach((key, value) {
        request = request.eq(key, value);
      });
    }

    if (orderBy != null) {
      request = request.order(orderBy, ascending: ascending);
    }
    final response = await request;
    return List<Map<String, dynamic>>.from(response);
  }

  @override
  Future<List<Map<String, dynamic>>> search(
    String table, {
    required String column,
    required String query,
    String columns = '*',
  }) async {
    final response = await _client
        .from(table)
        .select(columns)
        .ilike(column, '%$query%')
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }

  @override
  Future<Map<String, dynamic>?> selectById(
    String table, {
    required Object id,
    String idColumn = 'id',
    String columns = '*',
  }) async {
    final response = await _client
        .from(table)
        .select(columns)
        .eq(idColumn, id)
        .maybeSingle();

    return response;
  }

  @override
  Future<List<Map<String, dynamic>>> selectTopRated(
    String table, {
    String columns = '*',
    int limit = 10,
  }) async {
    final response = await _client
        .from(table)
        .select(columns)
        .order('rating', ascending: false)
        .limit(limit);

    return List<Map<String, dynamic>>.from(response);
  }

  @override
  Future<Map<String, dynamic>> insert(
    String table, {
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await _client.from(table).insert(data).select().single();

      return response;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<Map<String, dynamic>>> rpc(
    String functionName, {
    Map<String, dynamic> params = const {},
  }) async {
    final response = await _client.rpc(functionName, params: params);

    return List<Map<String, dynamic>>.from(response);
  }

  @override
  Future<Map<String, dynamic>> update(
    String table, {
    required Object id,
    String idColumn = 'id',
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await _client
          .from(table)
          .update(data)
          .eq(idColumn, id)
          .select()
          .single();

      return response;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
