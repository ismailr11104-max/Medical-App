import 'package:flutter/material.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/widgets/custom_avatar.dart';
import 'package:medical_app/feature/chat/domain/entities/conversation_entity.dart';

class ChatHeader extends StatelessWidget {
  final ConversationEntity conversation;

  const ChatHeader({super.key, required this.conversation});

  @override
  Widget build(BuildContext context) {
    final DoctorEntity? doctor = conversation.doctor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFE8EEEE))),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.arrow_back_ios_new,
              size: 20,
              color: AppColors.textPrimary,
            ),
          ),

          CustomAvatar(
            imageUrl: doctor?.avatarUrl,
            radius: 23,
            child: const Icon(Icons.person, color: AppColors.primary),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctor?.fullName ?? 'Doctor',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  doctor?.jobTitle ?? 'Doctor',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
