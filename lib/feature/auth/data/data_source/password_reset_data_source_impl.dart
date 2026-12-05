import 'package:medical_app/core/models/user_model.dart';
import 'package:medical_app/core/services/network/auth_client.dart';
import 'package:medical_app/feature/auth/data/error/auth_error_mapper.dart';

import 'password_reset_data_source.dart';

class PasswordResetDataSourceImpl implements PasswordResetDataSource {
  final AuthClient authClient;

  PasswordResetDataSourceImpl(this.authClient);

  @override
  Future<void> sendResetOtp({required String email}) async {
    try {
      await authClient.sendPasswordResetOtp(email: email);
    } catch (e) {
      throw AuthErrorMapper.map(e);
    }
  }

  @override
  Future<UserModel> verifyResetOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final response = await authClient.verifyPasswordResetOtp(
        email: email,
        otp: otp,
      );

      if (response.user == null) {
        throw Exception('OTP verification failed.');
      }

      return UserModel.fromSupaBaseUser(response.user!);
    } catch (e) {
      throw AuthErrorMapper.map(e);
    }
  }

  @override
  Future<void> updatePassword({required String newPassword}) async {
    try {
      await authClient.updatePassword(newPassword: newPassword);
    } catch (e) {
      throw AuthErrorMapper.map(e);
    }
  }
}
