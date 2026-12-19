import 'package:flutter/material.dart';
import 'package:medical_app/feature/chat/domain/entities/conversation_entity.dart';
import 'package:medical_app/feature/chat/presentaion/widgets/chat_details/chat_header.dart';
import 'package:medical_app/feature/chat/presentaion/widgets/chat_details/message_input.dart';
import 'package:medical_app/feature/chat/presentaion/widgets/chat_details/messages_list.dart';

class ChatDetailsBody extends StatelessWidget {
  final ConversationEntity conversation;

  const ChatDetailsBody({super.key, required this.conversation});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ChatHeader(conversation: conversation),
        const Expanded(child: MessagesList()),
        MessageInput(conversation: conversation),
      ],
    );
  }
}
