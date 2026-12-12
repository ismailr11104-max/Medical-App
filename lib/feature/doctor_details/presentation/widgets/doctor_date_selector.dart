import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';

class DoctorDateSelector extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  const DoctorDateSelector({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  static const Color primaryColor = Color(0xFF199A8E);

  static const List<String> weekdays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    return SizedBox(
      height: 62,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 14,

        separatorBuilder: (context, index) => const SizedBox(width: 12),

        itemBuilder: (context, index) {
          final date = DateTime(today.year, today.month, today.day + index);

          final isSelected =
              date.year == selectedDate.year &&
              date.month == selectedDate.month &&
              date.day == selectedDate.day;

          return GestureDetector(
            onTap: () => onDateSelected(date),

            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 44,
              decoration: BoxDecoration(
                color: isSelected ? primaryColor : Colors.white,

                borderRadius: BorderRadius.circular(15),

                border: Border.all(
                  color: isSelected ? primaryColor : const Color(0xFFE5F0EF),
                ),
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    weekdays[date.weekday - 1],
                    style: AppTextStyles.regular10.copyWith(
                      color: isSelected
                          ? Colors.white70
                          : const Color(0xFF9CA3AF),
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    '${date.day}',
                    style: AppTextStyles.semiBold16.copyWith(
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF101623),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
