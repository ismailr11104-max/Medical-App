import 'package:flutter/material.dart';
import 'package:medical_app/core/enums/blood_type.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';

class BloodTypeDropdown extends StatelessWidget {
  final String? value;
  final ValueChanged<String?> onChanged;

  const BloodTypeDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: const InputDecoration(
        hintText: 'Select blood type',
        prefixIcon: Icon(
          Icons.bloodtype_outlined,
          color: AppColors.textSecondary,
        ),
      ),
      items: BloodType.values.map((type) {
        return DropdownMenuItem<String>(
          value: type.value,
          child: Text(
            type.value,
            style: AppTextStyles.regular15.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }).toList(),
      validator: (value) {
        if (value == null) {
          return 'Please select your blood type';
        }
        return null;
      },
      onChanged: onChanged,
    );
  }
}
