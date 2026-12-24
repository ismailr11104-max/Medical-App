import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/core/widgets/custom_button.dart';

class ResetSuccessDialog extends StatelessWidget {
  final VoidCallback onLoginPressed;

  const ResetSuccessDialog({super.key, required this.onLoginPressed});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.background,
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
                color: AppColors.lightPrimary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: AppColors.primary,
                size: 48,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Password Changed!',
              style: AppTextStyles.bold22.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Your password has been changed successfully. You can now log in with your new password.',
              textAlign: TextAlign.center,
              style: AppTextStyles.regular15.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            CustomButton(text: 'Back to Login', onPressed: onLoginPressed),
          ],
        ),
      ),
    );
  }
}
