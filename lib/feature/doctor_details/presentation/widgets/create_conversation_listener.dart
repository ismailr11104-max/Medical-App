import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/create_conversation/create_conversation_cubit.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/create_conversation/create_conversation_state.dart';
import 'package:medical_app/feature/chat/presentaion/screens/chat_details_view.dart';

class CreateConversationListener extends StatelessWidget {
  final Widget child;

  const CreateConversationListener({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<CreateConversationCubit, CreateConversationState>(
      listener: (context, state) {
        if (state is CreateConversationSuccess) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ChatDetailsView(conversation: state.conversation),
            ),
          );
        }

        if (state is CreateConversationFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: child,
    );
  }
}
