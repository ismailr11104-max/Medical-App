import 'dart:convert';

import 'package:sqflite/sqflite.dart';

import 'local_database.dart';
import 'local_storage_service.dart';

class LocalStorageServiceImpl implements LocalStorageService {
  final LocalDatabase localDatabase;

  LocalStorageServiceImpl(this.localDatabase);

  @override
  Future<void> saveData({
    required String key,
    required List<Map<String, dynamic>> data,
  }) async {
    final db = await localDatabase.database;

    await db.insert('local_cache', {
      'cache_key': key,
      'data': jsonEncode(data),
      'updated_at': DateTime.now().millisecondsSinceEpoch,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<List<Map<String, dynamic>>?> getData(String key) async {
    final db = await localDatabase.database;

    final result = await db.query(
      'local_cache',
      where: 'cache_key = ?',
      whereArgs: [key],
      limit: 1,
    );

    if (result.isEmpty) return null;

    try {
      final decoded = jsonDecode(result.first['data'] as String);

      return List.from(decoded.map((item) => Map<String, dynamic>.from(item)));
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> removeData(String key) async {
    final db = await localDatabase.database;

    await db.delete('local_cache', where: 'cache_key = ?', whereArgs: [key]);
  }

  @override
  Future<void> clearAll() async {
    final db = await localDatabase.database;

    await db.delete('local_cache');
  }

  @override
  Future<void> saveItem({
    required String key,
    required Map<String, dynamic> data,
  }) async {
    await saveData(key: key, data: [data]);
  }

  @override
  Future<Map<String, dynamic>?> getItem(String key) async {
    final data = await getData(key);

    if (data == null || data.isEmpty) {
      return null;
    }

    return data.first;
  }
}
