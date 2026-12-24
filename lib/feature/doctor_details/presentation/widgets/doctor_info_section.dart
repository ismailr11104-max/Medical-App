import 'package:flutter/material.dart';
import 'package:medical_app/core/models/doctor_model.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/core/widgets/custom_network_image.dart';

class DoctorInfoSection extends StatelessWidget {
  final DoctorModel doctor;

  const DoctorInfoSection({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: doctor.avatarUrl != null && doctor.avatarUrl!.isNotEmpty
              ? CustomNetworkImage(
                  imageUrl: doctor.avatarUrl!,
                  width: 114,
                  height: 110,
                  fit: BoxFit.cover,
                )
              : Container(
                  width: 114,
                  height: 110,
                  color: AppColors.lightPrimary,
                  child: const Icon(
                    Icons.person,
                    size: 45,
                    color: AppColors.primary,
                  ),
                ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                doctor.fullName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bold18.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                doctor.jobTitle ?? '',
                style: AppTextStyles.regular12.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.star, color: AppColors.primary, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    doctor.rating?.toString() ?? '0.0',
                    style: AppTextStyles.medium12.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    color: AppColors.textSecondary,
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '800m away',
                    style: AppTextStyles.regular12.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
