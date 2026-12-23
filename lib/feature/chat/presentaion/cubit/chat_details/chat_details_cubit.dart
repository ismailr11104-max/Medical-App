import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/auth/domain/use_cases/session_usecases.dart';
import 'package:medical_app/feature/chat/domain/entities/message_entity.dart';
import 'package:medical_app/feature/chat/domain/use_case/get_messages_usecase.dart';
import 'package:medical_app/feature/chat/domain/use_case/send_message_usecase.dart';
import 'package:medical_app/feature/chat/domain/use_case/watch_messages_usecase.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/chat_details/chat_details_state.dart';

class ChatDetailsCubit extends Cubit<ChatDetailsState> {
  final GetMessagesUseCase _getMessagesUseCase;
  final SendMessageUseCase _sendMessageUseCase;
  final WatchMessagesUseCase _watchMessagesUseCase;
  final GetCurrentUserIdUseCase _getCurrentUserIdUseCase;

  StreamSubscription? _messagesSubscription;

  final List<MessageEntity> _messages = [];

  ChatDetailsCubit(
    this._getMessagesUseCase,
    this._sendMessageUseCase,
    this._watchMessagesUseCase,
    this._getCurrentUserIdUseCase,
  ) : super(const ChatDetailsInitial());

  // Get current patient ID.
  String? get currentPatientId {
    final result = _getCurrentUserIdUseCase();
    return result.fold((failure) => null, (userId) => userId);
  }

  // Get current messages.
  List<MessageEntity> get messages => List.unmodifiable(_messages);

  // Initialize conversation.
  Future<void> initialize(String conversationId) async {
    await stopWatchingMessages();

    if (isClosed) return;

    _messages.clear();

    await getMessages(conversationId);

    if (isClosed) return;

    await watchMessages(conversationId);
  }

  // Get conversation messages.
  Future<void> getMessages(String conversationId) async {
    emit(const ChatDetailsLoading());

    final result = await _getMessagesUseCase(conversationId);

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(ChatDetailsFailure(failure.message));
      },
      (messages) {
        _messages
          ..clear()
          ..addAll(messages);

        emit(ChatDetailsSuccess(List.unmodifiable(_messages)));
      },
    );
  }

  // Send patient message.
  Future<void> sendMessage({
    required String conversationId,
    required String senderId,
    required String message,
  }) async {
    final trimmedMessage = message.trim();

    if (trimmedMessage.isEmpty) return;

    emit(ChatDetailsSending(List.unmodifiable(_messages)));

    final result = await _sendMessageUseCase(
      conversationId: conversationId,
      senderId: senderId,
      message: trimmedMessage,
    );

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(
          ChatDetailsSendFailure(
            message: failure.message,
            messages: List.unmodifiable(_messages),
          ),
        );
      },
      (newMessage) {
        _addMessage(newMessage);
        emit(ChatDetailsSuccess(List.unmodifiable(_messages)));
      },
    );
  }

  // Watch new messages.
  Future<void> watchMessages(String conversationId) async {
    await stopWatchingMessages();

    if (isClosed) return;

    _messagesSubscription = _watchMessagesUseCase(conversationId).listen(
      (result) {
        if (isClosed) return;

        result.fold(
          (failure) {
            emit(ChatDetailsFailure(failure.message));
          },
          (newMessage) {
            _addMessage(newMessage);
            emit(ChatDetailsSuccess(List.unmodifiable(_messages)));
          },
        );
      },
      onError: (error) {
        if (!isClosed) {
          emit(ChatDetailsFailure(error.toString()));
        }
      },
    );
  }

  // Add new message without duplicates.
  void _addMessage(MessageEntity newMessage) {
    final exists = _messages.any((message) => message.id == newMessage.id);

    if (exists) return;

    _messages.add(newMessage);

    _messages.sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  // Stop listening to messages.
  Future<void> stopWatchingMessages() async {
    await _messagesSubscription?.cancel();
    _messagesSubscription = null;
  }

  @override
  Future<void> close() async {
    await stopWatchingMessages();
    await super.close();
  }
}
