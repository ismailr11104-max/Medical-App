import 'dart:async';
import 'dart:io';

import 'package:medical_app/core/error/exceptions.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

class ErrorHandler {
  static AppException handle(Object error) {
    if (error is AppException) return error;

    if (error is SocketException || error is TimeoutException) {
      return NetworkException(
        'No internet connection. Please check your network.',
      );
    }

    if (error is supabase.PostgrestException) {
      return ServerException(
        'Something went wrong on our server. Please try again.',
        error.code,
      );
    }

    if (error is FormatException || error is TypeError) {
      return ServerException('Failed to process server data.');
    }

    return ServerException('Something went wrong. Please try again.');
  }
}
