import 'package:medical_app/core/models/user_model.dart';

abstract class PasswordResetDataSource {
  Future<void> sendResetOtp({required String email});

  Future<UserModel> verifyResetOtp({
    required String email,
    required String otp,
  });

  Future<void> updatePassword({required String newPassword});
}
