import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';

class ConversationLastMessage extends StatelessWidget {
  final String message;

  const ConversationLastMessage({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Text(
      message,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: AppTextStyles.regular12.copyWith(color: AppColors.textSecondary),
    );
  }
}
