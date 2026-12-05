import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/models/user_model.dart';
import 'package:medical_app/core/services/network/auth_client.dart';
import 'package:medical_app/feature/auth/data/error/auth_error_mapper.dart';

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
    try {
      final response = await authClient.signUpWithEmail(
        email: email,
        password: password,
        name: name,
      );
      if (response.user == null) {
        throw AuthException('Failed to create account. Please try again.');
      }
      return UserModel.fromSupaBaseUser(response.user!);
    } catch (e) {
      throw AuthErrorMapper.map(e);
    }
  }
}
