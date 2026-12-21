import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/conversations/conversations_cubit.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/conversations/conversations_state.dart';
import 'package:medical_app/feature/chat/presentaion/screens/chat_details_view.dart';
import 'package:medical_app/feature/chat/presentaion/widgets/conversations/conversation_item.dart';

class ConversationsBody extends StatelessWidget {
  const ConversationsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 18),

        const Text('Message', style: AppTextStyles.bold20),

        const SizedBox(height: 25),

        Expanded(
          child: BlocBuilder<ConversationsCubit, ConversationsState>(
            builder: (context, state) {
              if (state is ConversationsLoading) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                );
              }

              if (state is ConversationsFailure) {
                return Center(
                  child: Text(
                    state.message,
                    style: AppTextStyles.regular14.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                );
              }

              if (state is ConversationsSuccess) {
                if (state.conversations.isEmpty) {
                  return Center(
                    child: Text(
                      'No conversations yet',
                      style: AppTextStyles.regular14.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  itemCount: state.conversations.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 20),
                  itemBuilder: (context, index) {
                    final conversation = state.conversations[index];

                    return ConversationItem(
                      conversation: conversation,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ChatDetailsView(conversation: conversation),
                          ),
                        );
                      },
                    );
                  },
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
