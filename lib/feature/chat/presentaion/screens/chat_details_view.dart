import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/feature/chat/domain/entities/conversation_entity.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/chat_details/chat_details_cubit.dart';
import 'package:medical_app/feature/chat/presentaion/widgets/chat_details/chat_details_body.dart';

class ChatDetailsView extends StatelessWidget {
  final ConversationEntity conversation;

  const ChatDetailsView({super.key, required this.conversation});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di<ChatDetailsCubit>()..initialize(conversation.id),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(child: ChatDetailsBody(conversation: conversation)),
      ),
    );
  }
}
