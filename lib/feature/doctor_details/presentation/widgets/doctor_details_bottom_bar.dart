import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/widgets/custom_button.dart';

class DoctorDetailsBottomBar extends StatelessWidget {
  final VoidCallback onBookAppointment;
  final VoidCallback onChatPressed;

  const DoctorDetailsBottomBar({
    super.key,
    required this.onBookAppointment,
    required this.onChatPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            InkWell(
              onTap: onChatPressed,
              borderRadius: BorderRadius.circular(14),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.lightPrimary,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.chat_bubble_outline,
                  color: AppColors.primary,
                  size: 22,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CustomButton(
                text: 'Book Appointment',
                onPressed: onBookAppointment,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
