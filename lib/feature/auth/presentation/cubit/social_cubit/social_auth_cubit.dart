import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/auth/domain/use_cases/social_auth_usecase.dart';
import 'package:medical_app/feature/auth/presentation/cubit/social_cubit/social_auth_state.dart';

class SocialAuthCubit extends Cubit<SocialAuthState> {
  final SocialAuthUsecase _socialAuthUsecase;

  SocialAuthCubit(this._socialAuthUsecase) : super(SocialAuthInitial());

  Future<void> signInWithGoogle() async {
    emit(SocialAuthLoading());

    final result = await _socialAuthUsecase.signInWithGoogle();

    result.fold(
      (failure) => emit(SocialAuthFailure(failure)),
      (user) => emit(SocialAuthSuccess(user)),
    );
  }

  Future<void> signInWithFacebook() async {
    emit(SocialAuthLoading());

    final result = await _socialAuthUsecase.signInWithFacebook();

    result.fold(
      (failure) => emit(SocialAuthFailure(failure)),
      (_) => emit(SocialAuthFacebookLaunched()),
    );
  }
}
