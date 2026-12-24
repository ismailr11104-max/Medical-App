import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';

class HealthStatsRow extends StatelessWidget {
  const HealthStatsRow({
    super.key,
    required this.bloodType,
    required this.gender,
    required this.age,
  });

  final String bloodType;
  final String gender;
  final String age;

  @override
  Widget build(BuildContext context) {
    final dividerColor = AppColors.background.withValues(alpha: 0.38);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: IntrinsicHeight(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _HealthStatItem(
              icon: Icons.bloodtype,
              title: 'Blood Type',
              value: bloodType,
            ),
            VerticalDivider(color: dividerColor, thickness: 1),
            _HealthStatItem(
              icon: Icons.person_outline,
              title: 'Gender',
              value: gender,
            ),
            VerticalDivider(color: dividerColor, thickness: 1),
            _HealthStatItem(
              icon: Icons.cake_outlined,
              title: 'Age',
              value: age,
            ),
          ],
        ),
      ),
    );
  }
}

class _HealthStatItem extends StatelessWidget {
  const _HealthStatItem({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.background, size: 26),
        const SizedBox(height: 6),
        Text(
          title,
          style: AppTextStyles.regular10.copyWith(
            color: AppColors.background.withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTextStyles.semiBold16.copyWith(color: AppColors.background),
        ),
      ],
    );
  }
}
