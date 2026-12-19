import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/chat/domain/use_case/create_conversation_usecase.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/create_conversation/create_conversation_state.dart';

class CreateConversationCubit extends Cubit<CreateConversationState> {
  final CreateConversationUseCase _createConversationUseCase;

  CreateConversationCubit(this._createConversationUseCase)
    : super(const CreateConversationInitial());

  Future<void> createConversation({
    required String patientId,
    required String doctorId,
  }) async {
    if (state is CreateConversationLoading) return;

    emit(const CreateConversationLoading());

    final result = await _createConversationUseCase(
      patientId: patientId,
      doctorId: doctorId,
    );

    if (isClosed) return;

    result.fold(
      (failure) => emit(CreateConversationFailure(failure.message)),
      (conversation) => emit(CreateConversationSuccess(conversation)),
    );
  }
}
