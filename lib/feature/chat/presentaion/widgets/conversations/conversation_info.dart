import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/core/utils/date_formatter.dart';
import 'package:medical_app/feature/chat/presentaion/widgets/conversations/conversation_last_message.dart';

class ConversationInfo extends StatelessWidget {
  final String doctorName;
  final String lastMessage;
  final DateTime? lastMessageAt;

  const ConversationInfo({
    super.key,
    required this.doctorName,
    required this.lastMessage,
    this.lastMessageAt,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                doctorName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.semiBold14.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              DateFormatter.formatTime(lastMessageAt),
              style: AppTextStyles.regular10.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ConversationLastMessage(message: lastMessage),
      ],
    );
  }
}
