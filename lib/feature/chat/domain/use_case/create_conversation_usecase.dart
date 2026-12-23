import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/chat/domain/entities/conversation_entity.dart';
import 'package:medical_app/feature/chat/domain/repo/conversations_repository.dart';

class CreateConversationUseCase {
  final ConversationsRepository _repository;

  CreateConversationUseCase(this._repository);

  Future<Either<Failure, ConversationEntity>> call({
    required String patientId,
    required String doctorId,
  }) {
    return _repository.getOrCreateConversation(
      patientId: patientId,
      doctorId: doctorId,
    );
  }
}
