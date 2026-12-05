import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/auth/domain/use_cases/send_reset_otp_use_case.dart';
import 'package:medical_app/feature/auth/domain/use_cases/update_password_use_case.dart';
import 'package:medical_app/feature/auth/domain/use_cases/verify_reset_otp_use_case.dart';

import 'password_reset_state.dart';

class PasswordResetCubit extends Cubit<PasswordResetState> {
  final SendResetOtpUseCase _sendResetOtpUseCase;
  final VerifyResetOtpUseCase _verifyResetOtpUseCase;
  final UpdatePasswordUseCase _updatePasswordUseCase;

  ResetStep step = ResetStep.email;
  int resendCount = 0;

  PasswordResetCubit(
    this._sendResetOtpUseCase,
    this._verifyResetOtpUseCase,
    this._updatePasswordUseCase,
  ) : super(PasswordResetInitial());

  Future<void> sendResetOtp({
    required String email,
    bool isResend = false,
  }) async {
    emit(SendResetOtpLoading(isResend: isResend));

    final result = await _sendResetOtpUseCase(email: email);

    result.fold((failure) => emit(PasswordResetFailure(failure.message)), (_) {
      if (isResend) {
        resendCount++;
      } else {
        step = ResetStep.otp;
      }

      emit(SendResetOtpSuccess(isResend: isResend));
    });
  }

  Future<void> verifyResetOtp({
    required String email,
    required String otp,
  }) async {
    emit(VerifyResetOtpLoading());

    final result = await _verifyResetOtpUseCase(email: email, otp: otp);

    result.fold((failure) => emit(PasswordResetFailure(failure.message)), (
      user,
    ) {
      step = ResetStep.newPassword;
      emit(VerifyResetOtpSuccess(user));
    });
  }

  Future<void> updatePassword({required String newPassword}) async {
    emit(UpdatePasswordLoading());

    final result = await _updatePasswordUseCase(newPassword: newPassword);

    result.fold(
      (failure) => emit(PasswordResetFailure(failure.message)),
      (_) => emit(UpdatePasswordSuccess()),
    );
  }

  void goBack() {
    switch (step) {
      case ResetStep.newPassword:
        step = ResetStep.otp;

      case ResetStep.otp:
        step = ResetStep.email;

      case ResetStep.email:
        return;
    }

    emit(PasswordResetStepChanged(step));
  }
}
