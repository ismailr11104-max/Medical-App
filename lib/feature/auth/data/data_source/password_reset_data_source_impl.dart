import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/models/user_model.dart';
import 'package:medical_app/core/services/network/auth_client.dart';
import 'package:medical_app/feature/auth/data/data_source/social_auth_datasource.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

class SocialAuthDatasourceImpl implements SocialAuthDatasource {
  final AuthClient _authClient;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  bool _isInitialized = false;

  SocialAuthDatasourceImpl(this._authClient);

  Future<void> _initializeGoogleSignIn() async {
    if (_isInitialized) return;

    final webClientId = dotenv.env['SUPABASEGoogleClientID'];

    if (webClientId == null || webClientId.isEmpty) {
      throw const ServerException('Google Client ID is missing.');
    }

    await _googleSignIn.initialize(serverClientId: webClientId);

    _isInitialized = true;
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    await _initializeGoogleSignIn();

    final googleUser = await _googleSignIn.authenticate();
    final idToken = googleUser.authentication.idToken;

    if (idToken == null) {
      throw const ServerException('Google authentication token is missing.');
    }

    final response = await _authClient.signInWithIdToken(
      provider: supabase.OAuthProvider.google,
      idToken: idToken,
    );

    final user = response.user;
    if (user == null) {
      throw const AuthException('Google authentication failed.');
    }

    return UserModel.fromSupaBaseUser(user);
  }

  @override
  Future<void> signInWithFacebook() async {
    final callback = dotenv.env['SUPABASEFacebook'];

    if (callback == null || callback.isEmpty) {
      throw const ServerException('Facebook redirect URL is missing.');
    }

    await _authClient.signInWithOAuth(
      supabase.OAuthProvider.facebook,
      callback,
    );
  }
}
