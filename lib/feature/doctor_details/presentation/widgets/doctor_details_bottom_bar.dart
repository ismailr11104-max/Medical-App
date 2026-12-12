import 'package:flutter/material.dart';
import 'package:medical_app/core/widgets/custom_button.dart';

class DoctorDetailsBottomBar extends StatelessWidget {
  final VoidCallback onBookAppointment;
  final VoidCallback? onChatPressed;

  const DoctorDetailsBottomBar({
    super.key,
    required this.onBookAppointment,
    this.onChatPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SafeArea(
        top: false,
        child: CustomButton(
          text: 'Book Appointment',
          onPressed: onBookAppointment,
        ),
      ),
    );
  }
}
