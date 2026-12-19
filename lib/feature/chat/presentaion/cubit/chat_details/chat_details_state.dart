import 'package:equatable/equatable.dart';
import 'package:medical_app/feature/chat/domain/entities/message_entity.dart';

abstract class ChatDetailsState extends Equatable {
  const ChatDetailsState();

  @override
  List<Object?> get props => [];
}

class ChatDetailsInitial extends ChatDetailsState {
  const ChatDetailsInitial();
}

class ChatDetailsLoading extends ChatDetailsState {
  const ChatDetailsLoading();
}

class ChatDetailsSuccess extends ChatDetailsState {
  final List<MessageEntity> messages;

  const ChatDetailsSuccess(this.messages);

  @override
  List<Object?> get props => [messages];
}

class ChatDetailsFailure extends ChatDetailsState {
  final String message;

  const ChatDetailsFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class ChatDetailsSending extends ChatDetailsState {
  final List<MessageEntity> messages;

  const ChatDetailsSending(this.messages);

  @override
  List<Object?> get props => [messages];
}

class ChatDetailsSendFailure extends ChatDetailsState {
  final String message;
  final List<MessageEntity> messages;

  const ChatDetailsSendFailure({required this.message, required this.messages});

  @override
  List<Object?> get props => [message, messages];
}
