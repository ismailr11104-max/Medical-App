import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/chat/data/data_sources/local/messages_local_data_source.dart';
import 'package:medical_app/feature/chat/data/data_sources/remote/messages_remote_data_source.dart';
import 'package:medical_app/feature/chat/data/models/message_model.dart';
import 'package:medical_app/feature/chat/domain/entities/message_entity.dart';
import 'package:medical_app/feature/chat/domain/repo/messages_repository.dart';

class MessagesRepositoryImpl implements MessagesRepository {
  final MessagesRemoteDataSource _remoteDataSource;
  final MessagesLocalDataSource _localDataSource;

  final Map<String, Future<Either<Failure, List<MessageEntity>>>>
  _refreshingConversations = {};

  MessagesRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<Either<Failure, List<MessageEntity>>> getMessages(
    String conversationId,
  ) async {
    try {
      final cachedData = await _localDataSource.getCachedMessages(
        conversationId,
      );

      if (cachedData != null) {
        final messages = cachedData
            .map((json) => MessageModel.fromJson(json))
            .toList();

        unawaited(refreshMessages(conversationId));

        return Right(messages);
      }
    } catch (e) {
      debugPrint('Failed to read messages cache: $e');
    }

    return refreshMessages(conversationId);
  }

  @override
  Future<Either<Failure, List<MessageEntity>>> refreshMessages(
    String conversationId,
  ) {
    final existingRequest = _refreshingConversations[conversationId];

    if (existingRequest != null) {
      return existingRequest;
    }

    final request = _fetchAndCacheMessages(conversationId);

    _refreshingConversations[conversationId] = request;

    return request.whenComplete(() {
      _refreshingConversations.remove(conversationId);
    });
  }

  Future<Either<Failure, List<MessageEntity>>> _fetchAndCacheMessages(
    String conversationId,
  ) async {
    try {
      final messages = await _remoteDataSource.getMessages(conversationId);

      try {
        await _localDataSource.cacheMessages(
          conversationId,
          messages.map((message) => message.toJson()).toList(),
        );
      } catch (e) {
        debugPrint('Failed to cache messages: $e');
      }

      return Right(messages);
    } on AppException catch (e) {
      return Left(mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MessageEntity>> sendMessage({
    required String conversationId,
    required String senderId,
    required String message,
  }) async {
    try {
      final result = await _remoteDataSource.sendMessage(
        conversationId: conversationId,
        senderId: senderId,
        message: message,
      );

      try {
        await _localDataSource.appendMessage(conversationId, result.toJson());
      } catch (e) {
        debugPrint('Failed to cache sent message: $e');
      }

      return Right(result);
    } on AppException catch (e) {
      return Left(mapExceptionToFailure(e));
    } on ArgumentError catch (e) {
      return Left(ValidationFailure(e.message.toString()));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, MessageEntity>> watchMessages(String conversationId) {
    return _remoteDataSource
        .watchMessages(conversationId)
        .transform(
          StreamTransformer<
            MessageModel,
            Either<Failure, MessageEntity>
          >.fromHandlers(
            handleData: (message, sink) async {
              try {
                await _localDataSource.appendMessage(
                  conversationId,
                  message.toJson(),
                );
              } catch (e) {
                debugPrint('Failed to cache realtime message: $e');
              }

              sink.add(Right(message));
            },
            handleError: (error, stackTrace, sink) {
              if (error is AppException) {
                sink.add(Left(mapExceptionToFailure(error)));
              } else {
                sink.add(Left(ServerFailure('Unexpected error: $error')));
              }
            },
          ),
        );
  }
}
