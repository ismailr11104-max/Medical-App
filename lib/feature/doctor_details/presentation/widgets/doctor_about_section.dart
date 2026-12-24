import 'package:flutter/material.dart';
import 'package:medical_app/core/models/doctor_model.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';

class DoctorAboutSection extends StatefulWidget {
  final DoctorModel doctor;

  const DoctorAboutSection({super.key, required this.doctor});

  @override
  State<DoctorAboutSection> createState() => _DoctorAboutSectionState();
}

class _DoctorAboutSectionState extends State<DoctorAboutSection> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final about = widget.doctor.about ?? 'No information available.';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About',
          style: AppTextStyles.semiBold16.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          child: Text(
            about,
            maxLines: isExpanded ? null : 3,
            overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
            style: AppTextStyles.regular12.copyWith(
              color: AppColors.textSecondary,
              height: 1.7,
            ),
          ),
        ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Text(
            isExpanded ? 'Read less' : 'Read more',
            style: AppTextStyles.medium12.copyWith(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}
