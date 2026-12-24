import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';

class DoctorTimeSelector extends StatelessWidget {
  final String? selectedTime;
  final List<String> bookedTimes;
  final ValueChanged<String> onTimeSelected;

  const DoctorTimeSelector({
    super.key,
    required this.selectedTime,
    required this.bookedTimes,
    required this.onTimeSelected,
  });

  final List<String> times = const [
    '09:00 AM',
    '10:00 AM',
    '11:00 AM',
    '01:00 PM',
    '02:00 PM',
    '03:00 PM',
    '04:00 PM',
    '07:00 PM',
    '08:00 PM',
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: times.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 14,
        crossAxisSpacing: 12,
        childAspectRatio: 2.1,
      ),
      itemBuilder: (context, index) {
        final time = times[index];
        final isUnavailable = bookedTimes.contains(time);
        final isSelected = selectedTime == time;

        return GestureDetector(
          onTap: isUnavailable ? null : () => onTimeSelected(time),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary
                  : isUnavailable
                  ? AppColors.surface
                  : AppColors.background,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.border,
              ),
            ),
            child: Text(
              isUnavailable ? '$time\nBooked' : time,
              textAlign: TextAlign.center,
              style: AppTextStyles.medium12.copyWith(
                color: isSelected
                    ? AppColors.background
                    : isUnavailable
                    ? AppColors.textSecondary
                    : AppColors.textPrimary,
              ),
            ),
          ),
        );
      },
    );
  }
}
