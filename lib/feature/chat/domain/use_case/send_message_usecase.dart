import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/chat/domain/entities/message_entity.dart';
import 'package:medical_app/feature/chat/domain/repo/messages_repository.dart';

class SendMessageUseCase {
  final MessagesRepository _repository;

  SendMessageUseCase(this._repository);

  Future<Either<Failure, MessageEntity>> call({
    required String conversationId,
    required String senderId,
    required String message,
  }) {
    return _repository.sendMessage(
      conversationId: conversationId,
      senderId: senderId,
      message: message,
    );
  }
}
