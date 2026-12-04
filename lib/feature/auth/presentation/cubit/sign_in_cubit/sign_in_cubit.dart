import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/auth/domain/use_cases/sign_in_use_case.dart';

import 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  final SignInUseCase _signInUseCase;
  SignInCubit(this._signInUseCase) : super(SignInInitial());

  Future<void> signIn({required String email, required String password}) async {
    emit(SignInLoading());

    final result = await _signInUseCase(email: email, password: password);

    result.fold(
      (failure) {
        emit(SignInFailure(failure.message));
      },
      (user) {
        emit(SignInSuccess(user));
      },
    );
  }
}
