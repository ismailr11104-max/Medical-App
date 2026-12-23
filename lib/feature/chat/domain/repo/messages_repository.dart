import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/chat/domain/entities/message_entity.dart';

abstract class MessagesRepository {
  Future<Either<Failure, List<MessageEntity>>> getMessages(
    String conversationId,
  );

  Future<Either<Failure, List<MessageEntity>>> refreshMessages(
    String conversationId,
  );

  Future<Either<Failure, MessageEntity>> sendMessage({
    required String conversationId,
    required String senderId,
    required String message,
  });

  Stream<Either<Failure, MessageEntity>> watchMessages(String conversationId);
}
