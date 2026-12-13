import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/feature/auth/domain/use_cases/session_usecases.dart';

part 'session_state.dart';

class SessionCubit extends Cubit<SessionState> {
  final GetCurrentUserUseCase _getCurrentUserUseCase;
  final GetCurrentUserIdUseCase _getCurrentUserIdUseCase;
  final SignOutUseCase _signOutUseCase;

  SessionCubit({
    required this._getCurrentUserUseCase,
    required this._getCurrentUserIdUseCase,
    required this._signOutUseCase,
  }) : super(SessionInitial());

  Future<void> getCurrentUser() async {
    emit(SessionLoading());

    final result = _getCurrentUserUseCase();

    result.fold(
      (failure) => emit(SessionError(failure.message)),
      (user) => emit(SessionUserLoaded(user)),
    );
  }

  Future<void> getCurrentUserId() async {
    emit(SessionLoading());

    final result = _getCurrentUserIdUseCase();

    result.fold(
      (failure) => emit(SessionError(failure.message)),
      (userId) => emit(SessionUserIdLoaded(userId)),
    );
  }

  Future<void> signOut() async {
    emit(SessionLoading());

    final result = await _signOutUseCase();

    result.fold(
      (failure) => emit(SessionError(failure.message)),
      (_) => emit(SessionSignedOut()),
    );
  }
}
