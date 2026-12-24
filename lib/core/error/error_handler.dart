import 'dart:async';
import 'dart:io';

import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

class ErrorHandler {
  static Failure handle(Object error) {
    if (error is NetworkException) {
      return Failure(error.message, 'network_error');
    }

    if (error is AppException) {
      return Failure(error.message, error.code);
    }

    if (error is SocketException || error is TimeoutException) {
      return const Failure(
        'Unable to connect to the internet. Please check your connection and try again.',
        'network_error',
      );
    }

    if (error is supabase.AuthException) {
      return _handleAuthError(error);
    }

    if (error is supabase.PostgrestException) {
      return _handlePostgrestError(error);
    }

    if (error is FormatException || error is TypeError) {
      return const Failure(
        'We could not process your request. Please try again later.',
        'parsing_error',
      );
    }

    return const Failure(
      'Something went wrong. Please try again later.',
      'unknown_error',
    );
  }

  static Failure _handleAuthError(supabase.AuthException error) {
    final message = error.message.toLowerCase();

    if (message.contains('invalid login credentials')) {
      return const Failure(
        'Incorrect email or password. Please check your details and try again.',
        'invalid_credentials',
      );
    }

    if (message.contains('user already registered')) {
      return const Failure(
        'This email address is already registered. Please sign in instead.',
        'user_exists',
      );
    }

    if (message.contains('email not confirmed')) {
      return const Failure(
        'Your email address has not been verified. Please check your inbox.',
        'email_not_confirmed',
      );
    }

    if (message.contains('password should be at least')) {
      return const Failure(
        'Your password is too short. Please choose a stronger password.',
        'weak_password',
      );
    }

    if (message.contains('user not found')) {
      return const Failure(
        'No account was found with these details.',
        'user_not_found',
      );
    }

    if (message.contains('email rate limit exceeded') ||
        message.contains('rate limit exceeded')) {
      return const Failure(
        'Too many attempts. Please wait a moment before trying again.',
        'rate_limit_exceeded',
      );
    }

    return const Failure(
      'We could not complete your authentication. Please try again.',
      'auth_error',
    );
  }

  static Failure _handlePostgrestError(supabase.PostgrestException error) {
    switch (error.code) {
      case '23505':
        return const Failure(
          'This information is already registered. Please use different details.',
          'duplicate_record',
        );

      case '23503':
        return const Failure(
          'This action cannot be completed because the related information is unavailable.',
          'related_record_error',
        );

      case '23514':
        if (error.message.contains('appointments_appointment_date_check')) {
          return const Failure(
            'Sorry, appointments are not available on this day. Please select another day.',
            'appointment_date_not_available',
          );
        }

        return const Failure(
          'Some of the information you entered is invalid. Please check your details.',
          'invalid_data',
        );

      case '23502':
        return const Failure(
          'Please fill in all required fields before continuing.',
          'required_field_missing',
        );

      case 'PGRST116':
        return const Failure(
          'The requested information could not be found.',
          'data_not_found',
        );

      case '42501':
        return const Failure(
          'You do not have permission to perform this action.',
          'permission_denied',
        );

      default:
        return const Failure(
          'We could not save your information. Please try again later.',
          'server_error',
        );
    }
  }
}
