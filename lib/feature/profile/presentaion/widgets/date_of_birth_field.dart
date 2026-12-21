import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/feature/profile/presentaion/widgets/profile_text_field.dart';

class DateOfBirthField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onTap;

  const DateOfBirthField({
    super.key,
    required this.controller,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ProfileTextField(
      label: 'Date of Birth',
      hintText: 'Select your date of birth',
      controller: controller,
      prefixIcon: const Icon(
        Icons.calendar_month_outlined,
        color: AppColors.textSecondary,
      ),
      readOnly: true,
      onTap: onTap,
    );
  }
}
