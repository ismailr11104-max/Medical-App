import 'package:flutter/material.dart';
import 'package:medical_app/feature/chat/domain/entities/conversation_entity.dart';
import 'package:medical_app/feature/chat/presentaion/widgets/conversations/conversation_avatar.dart';
import 'package:medical_app/feature/chat/presentaion/widgets/conversations/conversation_info.dart';

class ConversationItem extends StatelessWidget {
  final ConversationEntity conversation;
  final VoidCallback? onTap;

  const ConversationItem({super.key, required this.conversation, this.onTap});

  @override
  Widget build(BuildContext context) {
    final doctorName = conversation.doctor?.fullName ?? 'Doctor';
    final doctorImage = conversation.doctor?.avatarUrl;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Row(
        children: [
          ConversationAvatar(imageUrl: doctorImage, name: doctorName),
          const SizedBox(width: 14),
          Expanded(
            child: ConversationInfo(
              doctorName: doctorName,
              lastMessage: conversation.lastMessage ?? '',
              lastMessageAt: conversation.lastMessageAt,
            ),
          ),
        ],
      ),
    );
  }
}
