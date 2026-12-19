import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/auth/domain/use_cases/session_usecases.dart';
import 'package:medical_app/feature/chat/domain/use_case/get_conversations_usecase.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/conversations/conversations_state.dart';

class ConversationsCubit extends Cubit<ConversationsState> {
  final GetConversationsUseCase _getConversationsUseCase;
  final GetCurrentUserIdUseCase _getCurrentUserIdUseCase;

  ConversationsCubit(
    this._getConversationsUseCase,
    this._getCurrentUserIdUseCase,
  ) : super(const ConversationsInitial());

  String? get currentPatientId {
    final result = _getCurrentUserIdUseCase();

    return result.fold((failure) => null, (userId) => userId);
  }

  Future<void> loadConversations() async {
    emit(const ConversationsLoading());

    final userResult = _getCurrentUserIdUseCase();

    String? patientId;
    String? errorMessage;

    userResult.fold(
      (failure) {
        errorMessage = failure.message;
      },
      (userId) {
        patientId = userId;
      },
    );

    if (isClosed) return;

    if (errorMessage != null) {
      emit(ConversationsFailure(errorMessage!));
      return;
    }

    if (patientId == null || patientId!.isEmpty) {
      emit(const ConversationsFailure('User not logged in'));
      return;
    }

    await getConversations(patientId!);
  }

  Future<void> getConversations(String patientId) async {
    emit(const ConversationsLoading());

    final result = await _getConversationsUseCase(patientId);

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(ConversationsFailure(failure.message));
      },
      (conversations) {
        emit(ConversationsSuccess(conversations));
      },
    );
  }
}
