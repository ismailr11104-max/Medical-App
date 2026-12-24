import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/models/user_model.dart';
import 'package:medical_app/core/services/network/auth_client.dart';

import 'sign_in_data_source.dart';

class SignInDataSourceImpl implements SignInDataSource {
  final AuthClient authClient;

  SignInDataSourceImpl(this.authClient);

  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    final response = await authClient.signIn(email: email, password: password);

    if (response.user == null) {
      throw const AuthException('No account found with this email address.');
    }

    return UserModel.fromSupaBaseUser(response.user!);
  }
}
