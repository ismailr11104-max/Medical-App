import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/core/repositories/base_repository.dart';
import 'package:medical_app/feature/chat/data/data_sources/local/conversations_local_data_source.dart';
import 'package:medical_app/feature/chat/data/data_sources/remote/conversations_remote_data_source.dart';
import 'package:medical_app/feature/chat/data/models/conversation_model.dart';
import 'package:medical_app/feature/chat/domain/entities/conversation_entity.dart';
import 'package:medical_app/feature/chat/domain/repo/conversations_repository.dart';

class ConversationsRepositoryImpl
    extends BaseRepository<List<ConversationEntity>>
    implements ConversationsRepository {
  final ConversationsRemoteDataSource _remoteDataSource;
  final ConversationsLocalDataSource _localDataSource;

  final Map<String, Future<Either<Failure, List<ConversationEntity>>>>
  _refreshingPatients = {};

  ConversationsRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Stream<List<ConversationEntity>> watchConversations() => watch();

  @override
  Future<Either<Failure, List<ConversationEntity>>> getConversations(
    String patientId,
  ) async {
    try {
      final cachedData = await _localDataSource.getCachedConversations(
        patientId,
      );

      if (cachedData != null) {
        final conversations = cachedData
            .map(ConversationModel.fromJson)
            .toList();

        emit(conversations);

        unawaited(refreshConversations(patientId));

        return Right(conversations);
      }
    } catch (e) {
      debugPrint('Failed to read conversations cache: $e');
    }

    return refreshConversations(patientId);
  }

  @override
  Future<Either<Failure, List<ConversationEntity>>> refreshConversations(
    String patientId,
  ) {
    final existingRequest = _refreshingPatients[patientId];

    if (existingRequest != null) {
      return existingRequest;
    }

    final request = _fetchAndCacheConversations(patientId);

    _refreshingPatients[patientId] = request;

    return request.whenComplete(() {
      _refreshingPatients.remove(patientId);
    });
  }

  Future<Either<Failure, List<ConversationEntity>>> _fetchAndCacheConversations(
    String patientId,
  ) async {
    try {
      final conversations = await _remoteDataSource.getConversations(patientId);

      try {
        await _localDataSource.cacheConversations(
          patientId,
          conversations.map((conversation) => conversation.toJson()).toList(),
        );
      } catch (e) {
        debugPrint('Failed to cache conversations: $e');
      }

      emit(conversations);

      return Right(conversations);
    } on AppException catch (e) {
      return Left(mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ConversationEntity>> getOrCreateConversation({
    required String patientId,
    required String doctorId,
  }) async {
    try {
      final conversation = await _remoteDataSource.getOrCreateConversation(
        patientId: patientId,
        doctorId: doctorId,
      );

      final cachedData = await _localDataSource.getCachedConversations(
        patientId,
      );

      final conversations =
          cachedData?.map(ConversationModel.fromJson).toList() ??
          <ConversationEntity>[];

      final existingIndex = conversations.indexWhere(
        (item) => item.id == conversation.id,
      );

      if (existingIndex != -1) {
        conversations[existingIndex] = conversation;
      } else {
        conversations.insert(0, conversation);
      }

      await _localDataSource.cacheConversations(
        patientId,
        conversations
            .map((item) => (item as ConversationModel).toJson())
            .toList(),
      );

      emit(conversations);

      return Right(conversation);
    } on AppException catch (e) {
      return Left(mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
