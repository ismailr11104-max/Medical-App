import 'package:medical_app/core/services/network/auth_client.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthClientImpl implements AuthClient {
  final GoTrueClient _supabaseClient;

  AuthClientImpl(this._supabaseClient);

  @override
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await _supabaseClient.signInWithPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
    required String name,
  }) async {
    return await _supabaseClient.signUp(
      email: email,
      password: password,
      data: {'name': name},
    );
  }

  @override
  Future<void> sendPasswordResetOtp({required String email}) async {
    await _supabaseClient.resetPasswordForEmail(email);
  }

  @override
  Future<AuthResponse> verifyPasswordResetOtp({
    required String email,
    required String otp,
  }) async {
    return await _supabaseClient.verifyOTP(
      email: email,
      token: otp,
      type: OtpType.recovery,
    );
  }

  @override
  Future<UserResponse> updatePassword({required String newPassword}) async {
    return await _supabaseClient.updateUser(
      UserAttributes(password: newPassword),
    );
  }
}
