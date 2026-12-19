import 'package:equatable/equatable.dart';
import 'package:medical_app/feature/chat/domain/entities/conversation_entity.dart';

abstract class ConversationsState extends Equatable {
  const ConversationsState();

  @override
  List<Object?> get props => [];
}

class ConversationsInitial extends ConversationsState {
  const ConversationsInitial();
}

class ConversationsLoading extends ConversationsState {
  const ConversationsLoading();
}

class ConversationsSuccess extends ConversationsState {
  final List<ConversationEntity> conversations;

  const ConversationsSuccess(this.conversations);

  @override
  List<Object?> get props => [conversations];
}

class ConversationsFailure extends ConversationsState {
  final String message;

  const ConversationsFailure(this.message);

  @override
  List<Object?> get props => [message];
}
