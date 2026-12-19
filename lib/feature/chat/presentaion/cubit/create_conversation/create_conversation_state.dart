import 'package:equatable/equatable.dart';
import 'package:medical_app/feature/chat/domain/entities/conversation_entity.dart';

abstract class CreateConversationState extends Equatable {
  const CreateConversationState();

  @override
  List<Object?> get props => [];
}

class CreateConversationInitial extends CreateConversationState {
  const CreateConversationInitial();
}

class CreateConversationLoading extends CreateConversationState {
  const CreateConversationLoading();
}

class CreateConversationSuccess extends CreateConversationState {
  final ConversationEntity conversation;

  const CreateConversationSuccess(this.conversation);

  @override
  List<Object?> get props => [conversation];
}

class CreateConversationFailure extends CreateConversationState {
  final String message;

  const CreateConversationFailure(this.message);

  @override
  List<Object?> get props => [message];
}
