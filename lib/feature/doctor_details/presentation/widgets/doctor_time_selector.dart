import 'package:flutter/material.dart';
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

  static const Color primaryColor = Color(0xFF199A8E);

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
                  ? primaryColor
                  : isUnavailable
                  ? const Color(0xFFF2F5F4)
                  : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? primaryColor : const Color(0xFFB9D9D5),
              ),
            ),
            child: Text(
              isUnavailable ? '$time\nBooked' : time,
              textAlign: TextAlign.center,
              style: AppTextStyles.medium12.copyWith(
                color: isSelected
                    ? Colors.white
                    : isUnavailable
                    ? const Color(0xFFB0BDBA)
                    : const Color(0xFF101623),
              ),
            ),
          ),
        );
      },
    );
  }
}
