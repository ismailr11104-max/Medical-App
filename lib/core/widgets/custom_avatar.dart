import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';

class CustomAvatar extends StatelessWidget {
  final String? imageUrl;
  final double radius;
  final Widget child;

  const CustomAvatar({
    super.key,
    this.imageUrl,
    this.radius = 25,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl != null && imageUrl!.isNotEmpty;

    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.lightPrimary,
      backgroundImage: hasImage ? NetworkImage(imageUrl!) : null,
      child: hasImage ? null : child,
    );
  }
}
