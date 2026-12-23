import 'package:medical_app/feature/chat/data/models/message_model.dart';

abstract class MessagesRemoteDataSource {
  Future<List<MessageModel>> getMessages(String conversationId);

  Future<MessageModel> sendMessage({
    required String conversationId,
    required String senderId,
    required String message,
  });

  Stream<MessageModel> watchMessages(String conversationId);
}
