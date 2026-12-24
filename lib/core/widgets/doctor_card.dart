import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/core/widgets/custom_network_image.dart';

class DoctorCard extends StatelessWidget {
  final String name;
  final String specialty;
  final String rating;
  final String distance;
  final String? imageUrl;
  final VoidCallback? onTap;

  const DoctorCard({
    super.key,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.distance,
    this.imageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 145,
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 34,
                backgroundColor: AppColors.lightPrimary,
                child: imageUrl != null && imageUrl!.isNotEmpty
                    ? ClipOval(
                        child: CustomNetworkImage(
                          imageUrl: imageUrl!,
                          width: 68,
                          height: 68,
                          fit: BoxFit.cover,
                        ),
                      )
                    : const Icon(
                        Icons.person,
                        size: 35,
                        color: AppColors.primary,
                      ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.medium12.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              specialty,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.regular10.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const Spacer(),
            Row(
              children: [
                const Icon(Icons.star, color: AppColors.primary, size: 12),
                const SizedBox(width: 3),
                Text(rating, style: AppTextStyles.medium9),
                const SizedBox(width: 7),
                const Icon(
                  Icons.location_on,
                  color: AppColors.textSecondary,
                  size: 12,
                ),
                Expanded(
                  child: Text(
                    distance,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.regular10.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
