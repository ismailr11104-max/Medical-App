import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthClient {
  Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
    required String name,
  });

  Future<AuthResponse> signIn({
    required String email,
    required String password,
  });

  Future<void> sendPasswordResetOtp({required String email});

  Future<AuthResponse> verifyPasswordResetOtp({
    required String email,
    required String otp,
  });

  Future<UserResponse> updatePassword({required String newPassword});

  Future<AuthResponse> signInWithIdToken({
    required OAuthProvider provider,
    required String idToken,
  });

  Future<bool> signInWithOAuth(OAuthProvider provider, String callback);

  User? getCurrentUser();

  String? getCurrentUserId();

  Future<void> signOut();
}
