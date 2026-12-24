import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:pinput/pinput.dart';

class OtpInputField extends StatelessWidget {
  final TextEditingController controller;
  final bool enabled;
  final ValueChanged<String> onCompleted;

  const OtpInputField({
    super.key,
    required this.controller,
    required this.enabled,
    required this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final base = PinTheme(
      width: 48,
      height: 56,
      textStyle: AppTextStyles.semiBold20.copyWith(
        color: AppColors.textPrimary,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
    );

    return Center(
      child: Pinput(
        controller: controller,
        length: 6,
        enabled: enabled,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        defaultPinTheme: base,
        focusedPinTheme: base.copyWith(
          decoration: base.decoration!.copyWith(
            border: Border.all(color: AppColors.primary, width: 1.5),
          ),
        ),
        onCompleted: onCompleted,
      ),
    );
  }
}
