import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/feature/chat/domain/entities/message_entity.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/chat_details/chat_details_cubit.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/chat_details/chat_details_state.dart';
import 'package:medical_app/feature/chat/presentaion/widgets/chat_details/message_bubble.dart';

class MessagesList extends StatefulWidget {
  const MessagesList({super.key});

  @override
  State<MessagesList> createState() => _MessagesListState();
}

class _MessagesListState extends State<MessagesList> {
  final ScrollController _scrollController = ScrollController();

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChatDetailsCubit, ChatDetailsState>(
      listener: (context, state) {
        if (state is ChatDetailsSuccess) {
          _scrollToBottom();
        }

        if (state is ChatDetailsSendFailure) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        if (state is ChatDetailsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ChatDetailsFailure) {
          return Center(
            child: Text(
              state.message,
              style: AppTextStyles.regular14.copyWith(color: AppColors.error),
            ),
          );
        }

        List<MessageEntity> messages = [];

        if (state is ChatDetailsSuccess) {
          messages = state.messages;
        } else if (state is ChatDetailsSending) {
          messages = state.messages;
        } else if (state is ChatDetailsSendFailure) {
          messages = state.messages;
        }

        if (messages.isEmpty) {
          return Center(
            child: Text(
              'Start your conversation with the doctor',
              style: AppTextStyles.regular14.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          );
        }

        return ListView.builder(
          controller: _scrollController,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          itemCount: messages.length,
          itemBuilder: (context, index) {
            final message = messages[index];

            final isPatient = message.senderType.toLowerCase() == 'patient';

            final showTime =
                index == messages.length - 1 ||
                messages[index + 1].createdAt
                        .difference(message.createdAt)
                        .inMinutes >
                    5;

            return MessageBubble(
              message: message,
              isPatient: isPatient,
              showTime: showTime,
            );
          },
        );
      },
    );
  }
}
