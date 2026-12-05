import 'package:medical_app/core/models/user_model.dart';

abstract class SignInDataSource {
  Future<UserModel> signIn({required String email, required String password});
}
