import 'package:flutter/material.dart';
import 'package:medical_app/core/widgets/custom_network_image.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final String image;
  final VoidCallback? onTap;

  const CategoryItem({
    super.key,
    required this.title,
    required this.image,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: CustomNetworkImage(imageUrl: image, width: 24, height: 24),
          ),
          const SizedBox(height: 9),
          Text(
            title,
            style: AppTextStyles.regular12.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
