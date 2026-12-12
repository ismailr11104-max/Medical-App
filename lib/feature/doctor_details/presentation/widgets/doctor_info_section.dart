import 'package:flutter/material.dart';
import 'package:medical_app/core/models/doctor_model.dart';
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
        // Doctor Image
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
                  color: const Color(0xFFE8F4F2),
                  child: const Icon(
                    Icons.person,
                    size: 45,
                    color: Color(0xFF199A8E),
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
                  color: const Color(0xFF101623),
                ),
              ),

              const SizedBox(height: 4),

              Text(
                doctor.jobTitle ?? '',
                style: AppTextStyles.regular12.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),

              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.star, color: Color(0xFF199A8E), size: 16),

                  const SizedBox(width: 4),

                  Text(
                    doctor.rating?.toString() ?? '0.0',
                    style: AppTextStyles.medium12.copyWith(
                      color: const Color(0xFF199A8E),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.location_on, color: Colors.grey, size: 16),

                  const SizedBox(width: 4),

                  Text(
                    '800m away',
                    style: AppTextStyles.regular12.copyWith(color: Colors.grey),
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
