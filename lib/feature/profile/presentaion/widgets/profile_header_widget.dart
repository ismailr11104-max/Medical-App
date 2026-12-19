import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/core/widgets/custom_network_image.dart';

class ProfileHeaderWidget extends StatelessWidget {
  const ProfileHeaderWidget({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.onEditImage,
    required this.onMoreTap,
    this.isUploadingImage = false,
  });

  final String name;
  final String imageUrl;
  final VoidCallback onEditImage;
  final VoidCallback onMoreTap;
  final bool isUploadingImage;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: IconButton(
            onPressed: onMoreTap,
            icon: const Icon(Icons.more_vert, color: AppColors.background),
          ),
        ),
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            CircleAvatar(
              radius: 42.5,
              backgroundColor: AppColors.lightPrimary,
              child: ClipOval(
                child: isUploadingImage
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primary,
                        ),
                      )
                    : CustomNetworkImage(
                        imageUrl: imageUrl,
                        width: 85,
                        height: 85,
                        fit: BoxFit.cover,
                      ),
              ),
            ),
            GestureDetector(
              onTap: isUploadingImage ? null : onEditImage,
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: const BoxDecoration(
                  color: AppColors.background,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.camera_alt_outlined,
                  size: 14,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          name,
          style: AppTextStyles.semiBold18.copyWith(color: AppColors.background),
        ),
      ],
    );
  }
}
