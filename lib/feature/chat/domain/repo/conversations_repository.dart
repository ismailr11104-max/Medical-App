import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/chat/domain/entities/conversation_entity.dart';

abstract class ConversationsRepository {
  Stream<List<ConversationEntity>> watchConversations();

  Future<Either<Failure, List<ConversationEntity>>> getConversations(
    String patientId,
  );

  Future<Either<Failure, List<ConversationEntity>>> refreshConversations(
    String patientId,
  );

  Future<Either<Failure, ConversationEntity>> getOrCreateConversation({
    required String patientId,
    required String doctorId,
  });
}
