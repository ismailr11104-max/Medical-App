import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/chat/domain/entities/conversation_entity.dart';
import 'package:medical_app/feature/chat/domain/repo/conversations_repository.dart';

class GetConversationsUseCase {
  final ConversationsRepository _repository;

  GetConversationsUseCase(this._repository);

  Future<Either<Failure, List<ConversationEntity>>> call(String patientId) {
    return _repository.getConversations(patientId);
  }
}
