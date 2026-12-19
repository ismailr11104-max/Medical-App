import 'package:equatable/equatable.dart';

class MessageEntity extends Equatable {
  final String id;
  final String conversationId;
  final String senderId;
  final String senderType;
  final String message;
  final bool isRead;
  final DateTime createdAt;

  const MessageEntity({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.senderType,
    required this.message,
    required this.isRead,
    required this.createdAt,
  });

  @override
  List<Object> get props => [
    id,
    conversationId,
    senderId,
    senderType,
    message,
    isRead,
    createdAt,
  ];
}
