import 'package:medical_app/core/error/error_handler.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

class AuthErrorMapper {
  static AppException map(dynamic error) {
    if (error is supabase.AuthException) {
      final msg = error.message.toLowerCase();
      final code = error.code?.toLowerCase() ?? '';

      if (msg.contains('invalid login credentials') ||
          code == 'invalid_credentials') {
        return AuthException('Incorrect email or password.');
      }
      if (msg.contains('email not confirmed') ||
          code == 'email_not_confirmed') {
        return AuthException(
          'Please verify your email address before logging in.',
        );
      }
      if (msg.contains('user already registered') ||
          code == 'user_already_exists') {
        return AuthException('An account with this email already exists.');
      }
      if (msg.contains('password should be at least') ||
          code == 'weak_password') {
        return AuthException('Password must be at least 6 characters long.');
      }
      if (msg.contains('rate limit') || error.statusCode == '429') {
        return AuthException('Too many attempts. Please try again later.');
      }
      if (error.statusCode != null && error.statusCode!.startsWith('5')) {
        return ServerException(
          'Something went wrong on our server. Please try again.',
        );
      }

      return AuthException(error.message);
    }
    return ErrorHandler.handle(error);
  }
}
