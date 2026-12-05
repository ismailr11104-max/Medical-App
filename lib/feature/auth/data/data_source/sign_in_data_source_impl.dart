import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/models/user_model.dart';
import 'package:medical_app/core/services/network/auth_client.dart';
import 'package:medical_app/feature/auth/data/error/auth_error_mapper.dart';

import 'sign_in_data_source.dart';

class SignInDataSourceImpl implements SignInDataSource {
  final AuthClient authClient;

  SignInDataSourceImpl(this.authClient);

  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await authClient.signIn(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw AuthException('No account found with this email address.');
      }
      return UserModel.fromSupaBaseUser(response.user!);
    } catch (e) {
      throw AuthErrorMapper.map(e);
    }
  }
}
