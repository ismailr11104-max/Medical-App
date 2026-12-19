import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/chat/domain/entities/conversation_entity.dart';
import 'package:medical_app/feature/chat/domain/entities/message_entity.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<ConversationEntity>>> getConversations(
    String patientId,
  );

  Future<Either<Failure, ConversationEntity>> getOrCreateConversation({
    required String patientId,
    required String doctorId,
  });

  Future<Either<Failure, List<MessageEntity>>> getMessages(
    String conversationId,
  );

  Future<Either<Failure, MessageEntity>> sendMessage({
    required String conversationId,
    required String senderId,
    required String message,
  });

  Stream<Either<Failure, MessageEntity>> watchMessages(String conversationId);
}
