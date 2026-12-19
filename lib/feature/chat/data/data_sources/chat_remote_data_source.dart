import 'package:medical_app/feature/chat/data/models/conversation_model.dart';
import 'package:medical_app/feature/chat/data/models/message_model.dart';

abstract class ChatRemoteDataSource {
  Future<List<ConversationModel>> getConversations(String patientId);

  Future<ConversationModel> getOrCreateConversation({
    required String patientId,
    required String doctorId,
  });

  Future<List<MessageModel>> getMessages(String conversationId);

  Future<MessageModel> sendMessage({
    required String conversationId,
    required String senderId,
    required String message,
  });

  Stream<MessageModel> watchMessages(String conversationId);
}
