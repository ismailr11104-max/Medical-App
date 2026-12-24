import 'package:flutter/material.dart';
import 'package:medical_app/core/models/doctor_model.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/feature/doctor_details/presentation/widgets/doctor_date_selector.dart';

import 'doctor_about_section.dart';
import 'doctor_details_bottom_bar.dart';
import 'doctor_info_section.dart';
import 'doctor_time_selector.dart';

class DoctorDetailsBody extends StatelessWidget {
  final DoctorModel doctor;

  final DateTime selectedDate;
  final String? selectedTime;
  final List<String> bookedTimes;

  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<String> onTimeSelected;

  final VoidCallback onBookAppointment;
  final VoidCallback onChatPressed;

  const DoctorDetailsBody({
    super.key,
    required this.doctor,
    required this.selectedDate,
    required this.selectedTime,
    required this.bookedTimes,
    required this.onDateSelected,
    required this.onTimeSelected,
    required this.onBookAppointment,
    required this.onChatPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                DoctorInfoSection(doctor: doctor),
                const SizedBox(height: 28),
                DoctorAboutSection(doctor: doctor),
                const SizedBox(height: 28),
                DoctorDateSelector(
                  selectedDate: selectedDate,
                  onDateSelected: onDateSelected,
                ),
                const SizedBox(height: 28),
                const Divider(color: AppColors.border, thickness: 1),
                const SizedBox(height: 28),
                DoctorTimeSelector(
                  selectedTime: selectedTime,
                  bookedTimes: bookedTimes,
                  onTimeSelected: onTimeSelected,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
        DoctorDetailsBottomBar(
          onBookAppointment: onBookAppointment,
          onChatPressed: onChatPressed,
        ),
      ],
    );
  }
}
