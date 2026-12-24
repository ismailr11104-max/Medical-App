import 'package:flutter/material.dart';
import 'package:medical_app/core/enums/gender.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';

class GenderSelector extends StatelessWidget {
  final Gender? value;
  final ValueChanged<Gender> onChanged;

  const GenderSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return FormField<Gender>(
      key: ValueKey(value),
      initialValue: value,
      validator: (value) => value == null ? 'Please select your gender' : null,
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: Gender.values.map((gender) {
                final isSelected = field.value == gender;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: gender == Gender.male ? 12 : 0,
                    ),
                    child: OutlinedButton(
                      onPressed: () {
                        field.didChange(gender);
                        onChanged(gender);
                      },
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 52),
                        backgroundColor: isSelected
                            ? AppColors.lightPrimary
                            : AppColors.background,
                        foregroundColor: AppColors.primary,
                        side: BorderSide(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.border,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        '${gender.name[0].toUpperCase()}${gender.name.substring(1)}',
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            if (field.hasError) ...[
              const SizedBox(height: 6),
              Text(
                field.errorText!,
                style: AppTextStyles.regular12.copyWith(color: AppColors.error),
              ),
            ],
          ],
        );
      },
    );
  }
}
