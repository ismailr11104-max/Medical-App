import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/auth/presentation/cubit/password_reset/password_reset_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/password_reset/password_reset_state.dart';
import 'package:medical_app/feature/auth/presentation/widgets/create_new_password_step.dart';
import 'package:medical_app/feature/auth/presentation/widgets/forgot_password_step.dart';
import 'package:medical_app/feature/auth/presentation/widgets/verify_otp_step.dart';

class ResetPasswordBody extends StatefulWidget {
  final PasswordResetState state;

  const ResetPasswordBody({super.key, required this.state});

  @override
  State<ResetPasswordBody> createState() => _ResetPasswordBodyState();
}

class _ResetPasswordBodyState extends State<ResetPasswordBody> {
  final PageController _pageController = PageController();

  String _email = '';

  void _animateToPage(ResetStep step) {
    _pageController.animateToPage(
      step.index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _handleBack(PasswordResetCubit cubit) {
    FocusScope.of(context).unfocus();

    if (cubit.step == ResetStep.email) {
      Navigator.maybePop(context);
    } else {
      cubit.goBack();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PasswordResetCubit>();
    final state = widget.state;
    return BlocListener<PasswordResetCubit, PasswordResetState>(
      listener: (context, state) {
        switch (state) {
          case SendResetOtpSuccess(isResend: false):
            _animateToPage(cubit.step);
          case VerifyResetOtpSuccess():
          case PasswordResetStepChanged():
            _animateToPage(cubit.step);
          default:
            break;
        }
      },
      child: PopScope(
        canPop: cubit.step == ResetStep.email,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop) _handleBack(cubit);
        },
        child: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            ForgotPasswordStep(
              initialEmail: _email,
              isLoading: state is SendResetOtpLoading && !state.isResend,
              onSubmit: (email) {
                _email = email;
                cubit.sendResetOtp(email: email);
              },
            ),
            VerifyOtpStep(
              email: _email,
              isLoading: state is VerifyResetOtpLoading,
              isResending: state is SendResetOtpLoading && state.isResend,
              resendVersion: cubit.resendCount,
              onVerify: (otp) {
                cubit.verifyResetOtp(email: _email, otp: otp);
              },
              onResend: () {
                cubit.sendResetOtp(email: _email, isResend: true);
              },
            ),
            CreateNewPasswordStep(
              isLoading: state is UpdatePasswordLoading,
              onSubmit: (password) {
                cubit.updatePassword(newPassword: password);
              },
            ),
          ],
        ),
      ),
    );
  }
}
