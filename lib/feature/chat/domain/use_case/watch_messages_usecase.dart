import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/chat/domain/entities/message_entity.dart';
import 'package:medical_app/feature/chat/domain/repo/messages_repository.dart';

class WatchMessagesUseCase {
  final MessagesRepository _repository;

  WatchMessagesUseCase(this._repository);

  Stream<Either<Failure, MessageEntity>> call(String conversationId) {
    return _repository.watchMessages(conversationId);
  }
}
