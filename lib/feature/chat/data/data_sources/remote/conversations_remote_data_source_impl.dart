import 'package:medical_app/core/constants/table_names.dart';
import 'package:medical_app/core/services/network/database_client.dart';
import 'package:medical_app/feature/chat/data/data_sources/remote/conversations_remote_data_source.dart';
import 'package:medical_app/feature/chat/data/models/conversation_model.dart';

class ConversationsRemoteDataSourceImpl
    implements ConversationsRemoteDataSource {
  final DatabaseClient _databaseClient;

  ConversationsRemoteDataSourceImpl(this._databaseClient);

  static const String _columns = '''
    *,
    doctor:doctors (
      id,
      specialty_id,
      full_name,
      job_title,
      avatar_url,
      rating,
      about,
      consultation_fee,
      created_at
    )
  ''';

  @override
  Future<List<ConversationModel>> getConversations(String patientId) async {
    final response = await _databaseClient.select(
      TableNames.conversations,
      columns: _columns,
      filters: {'patient_id': patientId},
      orderBy: 'last_message_at',
      ascending: false,
    );

    return response.map((json) => ConversationModel.fromJson(json)).toList();
  }

  @override
  Future<ConversationModel> getOrCreateConversation({
    required String patientId,
    required String doctorId,
  }) async {
    final conversations = await _databaseClient.select(
      TableNames.conversations,
      columns: _columns,
      filters: {'patient_id': patientId, 'doctor_id': doctorId},
    );

    if (conversations.isNotEmpty) {
      return ConversationModel.fromJson(conversations.first);
    }

    final insertedConversation = await _databaseClient.insert(
      TableNames.conversations,
      data: {'patient_id': patientId, 'doctor_id': doctorId},
    );

    final createdConversations = await _databaseClient.select(
      TableNames.conversations,
      columns: _columns,
      filters: {'id': insertedConversation['id']},
    );

    if (createdConversations.isEmpty) {
      return ConversationModel.fromJson(insertedConversation);
    }

    return ConversationModel.fromJson(createdConversations.first);
  }
}
