import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/models/user_model.dart';
import 'package:medical_app/core/services/network/auth_client.dart';

import 'password_reset_data_source.dart';

class PasswordResetDataSourceImpl implements PasswordResetDataSource {
  final AuthClient authClient;

  PasswordResetDataSourceImpl(this.authClient);

  @override
  Future<void> sendResetOtp({required String email}) async {
    await authClient.sendPasswordResetOtp(email: email);
  }

  @override
  Future<UserModel> verifyResetOtp({
    required String email,
    required String otp,
  }) async {
    final response = await authClient.verifyPasswordResetOtp(
      email: email,
      otp: otp,
    );

    if (response.user == null) {
      throw const AuthException('OTP verification failed.');
    }

    return UserModel.fromSupaBaseUser(response.user!);
  }

  @override
  Future<void> updatePassword({required String newPassword}) async {
    await authClient.updatePassword(newPassword: newPassword);
  }
}
