import 'package:medical_app/core/models/user_model.dart';

abstract class SignUpDataSource {
  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
  });
}
