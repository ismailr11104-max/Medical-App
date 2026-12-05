import 'package:flutter/material.dart';
import 'package:medical_app/core/widgets/custom_button.dart';

class ResetSuccessDialog extends StatelessWidget {
  final VoidCallback onLoginPressed;

  const ResetSuccessDialog({super.key, required this.onLoginPressed});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: Color(0xFFE8F8EE),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 48,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Password Changed!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            const Text(
              'Your password has been changed successfully. You can now log in with your new password.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15),
            ),

            const SizedBox(height: 24),

            CustomButton(text: 'Back to Login', onPressed: onLoginPressed),
          ],
        ),
      ),
    );
  }
}
