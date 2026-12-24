import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/models/user_model.dart';
import 'package:medical_app/core/services/network/auth_client.dart';

import 'sign_up_data_source.dart';

class SignUpDataSourceImpl implements SignUpDataSource {
  final AuthClient authClient;

  SignUpDataSourceImpl(this.authClient);

  @override
  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await authClient.signUpWithEmail(
      email: email,
      password: password,
      name: name,
    );

    if (response.user == null) {
      throw const AuthException('Failed to create account. Please try again.');
    }

    return UserModel.fromSupaBaseUser(response.user!);
  }
}
