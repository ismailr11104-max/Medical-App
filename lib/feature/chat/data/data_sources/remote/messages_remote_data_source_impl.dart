import 'dart:async';

import 'package:medical_app/core/constants/table_names.dart';
import 'package:medical_app/core/services/network/database_client.dart';
import 'package:medical_app/core/services/network/supa_base_realtime_client.dart';
import 'package:medical_app/feature/chat/data/data_sources/remote/messages_remote_data_source.dart';
import 'package:medical_app/feature/chat/data/models/message_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MessagesRemoteDataSourceImpl implements MessagesRemoteDataSource {
  final DatabaseClient _databaseClient;
  final SupabaseRealtimeClient _realtimeClient;

  MessagesRemoteDataSourceImpl(this._databaseClient, this._realtimeClient);

  @override
  Future<List<MessageModel>> getMessages(String conversationId) async {
    final response = await _databaseClient.select(
      TableNames.messages,
      filters: {'conversation_id': conversationId},
      orderBy: 'created_at',
      ascending: true,
    );

    return response.map((json) => MessageModel.fromJson(json)).toList();
  }

  @override
  Future<MessageModel> sendMessage({
    required String conversationId,
    required String senderId,
    required String message,
  }) async {
    final trimmedMessage = message.trim();

    if (trimmedMessage.isEmpty) {
      throw ArgumentError('Message cannot be empty.');
    }

    final response = await _databaseClient.insert(
      TableNames.messages,
      data: {
        'conversation_id': conversationId,
        'sender_id': senderId,
        'sender_type': 'patient',
        'message': trimmedMessage,
        'is_read': false,
      },
    );

    return MessageModel.fromJson(response);
  }

  @override
  Stream<MessageModel> watchMessages(String conversationId) {
    late final RealtimeChannel channel;

    final controller = StreamController<MessageModel>();

    controller.onListen = () {
      channel = _realtimeClient.subscribeToTable(
        channelName: 'messages_$conversationId',
        table: 'messages',
        event: PostgresChangeEvent.insert,
        filterColumn: 'conversation_id',
        filterValue: conversationId,
        onChange: (payload) {
          try {
            final message = MessageModel.fromJson(payload.newRecord);

            if (!controller.isClosed) {
              controller.add(message);
            }
          } catch (e, stackTrace) {
            if (!controller.isClosed) {
              controller.addError(e, stackTrace);
            }
          }
        },
      );

      channel.subscribe();
    };

    controller.onCancel = () async {
      await _realtimeClient.unSubscribeFromTable(channel);
      await controller.close();
    };

    return controller.stream;
  }
}
