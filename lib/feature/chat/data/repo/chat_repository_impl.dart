import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/chat/data/data_sources/chat_remote_data_source.dart';
import 'package:medical_app/feature/chat/domain/entities/conversation_entity.dart';
import 'package:medical_app/feature/chat/domain/entities/message_entity.dart';
import 'package:medical_app/feature/chat/domain/repo/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource _remoteDataSource;

  ChatRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<ConversationEntity>>> getConversations(
    String patientId,
  ) async {
    try {
      final conversations = await _remoteDataSource.getConversations(patientId);

      return Right(conversations);
    } on AppException catch (e) {
      return Left(mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MessageEntity>>> getMessages(
    String conversationId,
  ) async {
    try {
      final messages = await _remoteDataSource.getMessages(conversationId);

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
        .map<Either<Failure, MessageEntity>>((message) => Right(message))
        .handleError((error) {
          if (error is AppException) {
            return Left(mapExceptionToFailure(error));
          } else {
            return Left(ServerFailure('Unexpected error: ${error.toString()}'));
          }
        });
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

      return Right(conversation);
    } on AppException catch (e) {
      return Left(mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
