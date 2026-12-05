import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/utils/app_snackbar.dart';
import 'package:medical_app/core/widgets/custom_app_bar.dart';
import 'package:medical_app/feature/auth/presentation/cubit/password_reset/password_reset_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/password_reset/password_reset_state.dart';
import 'package:medical_app/feature/auth/presentation/widgets/reset_password_body.dart';
import 'package:medical_app/feature/auth/presentation/widgets/reset_success_dialog.dart';

class ResetPasswordCubitView extends StatelessWidget {
  const ResetPasswordCubitView({super.key});

  void _handleState(BuildContext context, PasswordResetState state) {
    if (state is SendResetOtpSuccess) {
      AppSnackBar.showSuccess(context, 'Verification code sent successfully!');
    } else if (state is VerifyResetOtpSuccess) {
      AppSnackBar.showSuccess(context, 'Email verified successfully!');
    } else if (state is UpdatePasswordSuccess) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return ResetSuccessDialog(
            onLoginPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pop(context);
            },
          );
        },
      );
    } else if (state is PasswordResetFailure) {
      AppSnackBar.showError(context, state.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: ''),
      body: BlocConsumer<PasswordResetCubit, PasswordResetState>(
        listener: _handleState,
        builder: (context, state) {
          return ResetPasswordBody(state: state);
        },
      ),
    );
  }
}
