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
}
