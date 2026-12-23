import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/chat/domain/entities/message_entity.dart';
import 'package:medical_app/feature/chat/domain/repo/messages_repository.dart';

class GetMessagesUseCase {
  final MessagesRepository _repository;

  GetMessagesUseCase(this._repository);

  Future<Either<Failure, List<MessageEntity>>> call(String conversationId) {
    return _repository.getMessages(conversationId);
  }
}
