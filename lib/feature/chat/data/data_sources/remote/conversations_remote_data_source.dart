import 'package:medical_app/feature/chat/data/models/conversation_model.dart';

abstract class ConversationsRemoteDataSource {
  Future<List<ConversationModel>> getConversations(String patientId);

  Future<ConversationModel> getOrCreateConversation({
    required String patientId,
    required String doctorId,
  });
}
