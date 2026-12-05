import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';

class DontHaveAccountRow extends StatelessWidget {
  final VoidCallback onSignUpTap;

  const DontHaveAccountRow({super.key, required this.onSignUpTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account? ",
          style: AppTextStyles.medium14.copyWith(color: Color(0xFF717784)),
        ),
        GestureDetector(
          onTap: onSignUpTap,
          child: Text(
            'Sign Up',
            style: AppTextStyles.semiBold14.copyWith(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}
