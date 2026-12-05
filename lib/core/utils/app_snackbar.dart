import 'package:flutter/material.dart';

class AppSnackBar {
  static void showError(BuildContext context, String message) {
    _show(context, message, Colors.red);
  }

  static void showSuccess(BuildContext context, String message) {
    _show(context, message, const Color(0xFF199A8E));
  }

  static void _show(
    BuildContext context,
    String message,
    Color backgroundColor,
  ) {
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: backgroundColor,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }
}
