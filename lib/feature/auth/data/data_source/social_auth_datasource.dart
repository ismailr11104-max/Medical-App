import 'package:medical_app/core/models/user_model.dart';

abstract class SocialAuthDatasource {
  Future<UserModel> signInWithGoogle();
  Future<void> signInWithFacebook();
}
