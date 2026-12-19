import 'package:image_picker/image_picker.dart';

abstract class ProfileStorageDataSource {
  Future<String> uploadProfileImage({
    required String userId,
    required XFile image,
  });
}
