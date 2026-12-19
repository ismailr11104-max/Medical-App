import 'package:image_picker/image_picker.dart';
import 'package:medical_app/core/constants/table_names.dart';
import 'package:medical_app/core/services/network/storage_client.dart';

import 'profile_storage_data_source.dart';

class ProfileStorageDataSourceImpl implements ProfileStorageDataSource {
  final StorageClient _storageClient;

  ProfileStorageDataSourceImpl(this._storageClient);

  @override
  Future<String> uploadProfileImage({
    required String userId,
    required XFile image,
  }) async {
    final extension = image.name.split('.').last.toLowerCase();
    final imagePath = '$userId/avatar.$extension';

    await _storageClient.uploadBinary(
      bucket: TableNames.avatarsBucket,
      path: imagePath,
      bytes: await image.readAsBytes(),
      upsert: true,
    );

    return _storageClient.getPublicUrl(
      bucket: TableNames.avatarsBucket,
      path: imagePath,
    );
  }
}
