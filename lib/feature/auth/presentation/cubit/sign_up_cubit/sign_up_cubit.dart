import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/auth/domain/use_cases/sign_up_use_case.dart';

import 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpUseCase _signUpUseCase;

  SignUpCubit(this._signUpUseCase) : super(SignUpInitial());

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(SignUpLoading());

    final result = await _signUpUseCase(
      name: name,
      email: email,
      password: password,
    );

    result.fold(
      (failure) {
        emit(SignUpFailure(failure.message));
      },
      (user) {
        emit(SignUpSuccess(user));
      },
    );
  }
}
