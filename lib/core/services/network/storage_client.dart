import 'dart:typed_data';

abstract class StorageClient {
  Future<void> uploadBinary({
    required String bucket,
    required String path,
    required Uint8List bytes,
    bool upsert = true,
  });

  String getPublicUrl({required String bucket, required String path});
}
