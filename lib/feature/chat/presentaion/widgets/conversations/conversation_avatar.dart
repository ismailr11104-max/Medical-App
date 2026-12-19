import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/widgets/custom_avatar.dart';

class ConversationAvatar extends StatelessWidget {
  final String? imageUrl;
  final String name;

  const ConversationAvatar({super.key, this.imageUrl, required this.name});

  @override
  Widget build(BuildContext context) {
    return CustomAvatar(
      imageUrl: imageUrl,
      radius: 25,
      child: Text(
        name.isNotEmpty ? name[0].toUpperCase() : 'D',
        style: const TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
      ),
    );
  }
}
