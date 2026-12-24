import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/feature/chat/domain/entities/message_entity.dart';
import 'package:medical_app/feature/chat/presentaion/widgets/chat_details/message_time.dart';

class MessageBubble extends StatelessWidget {
  final MessageEntity message;
  final bool isPatient;
  final bool showTime;

  const MessageBubble({
    super.key,
    required this.message,
    required this.isPatient,
    this.showTime = false,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isPatient ? AppColors.primary : AppColors.surface;

    final textColor = isPatient ? AppColors.background : AppColors.textPrimary;

    return Align(
      alignment: isPatient ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: isPatient
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isPatient ? 18 : 4),
                  bottomRight: Radius.circular(isPatient ? 4 : 18),
                ),
              ),
              child: Text(
                message.message,
                style: AppTextStyles.regular14.copyWith(
                  color: textColor,
                  height: 1.5,
                ),
              ),
            ),
            if (showTime) ...[
              const SizedBox(height: 5),
              MessageTime(dateTime: message.createdAt, isPatient: isPatient),
            ],
          ],
        ),
      ),
    );
  }
}
