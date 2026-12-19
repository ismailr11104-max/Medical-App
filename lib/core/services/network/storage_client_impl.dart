import 'dart:typed_data';

import 'package:medical_app/core/services/network/storage_client.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StorageClientImpl implements StorageClient {
  final SupabaseStorageClient _storage;

  StorageClientImpl(this._storage);

  @override
  Future<void> uploadBinary({
    required String bucket,
    required String path,
    required Uint8List bytes,
    bool upsert = true,
  }) async {
    await _storage
        .from(bucket)
        .uploadBinary(path, bytes, fileOptions: FileOptions(upsert: upsert));
  }

  @override
  String getPublicUrl({required String bucket, required String path}) {
    return _storage.from(bucket).getPublicUrl(path);
  }
}
