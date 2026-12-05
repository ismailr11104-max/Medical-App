import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/feature/auth/presentation/cubit/password_reset/password_reset_cubit.dart';
import 'package:medical_app/feature/auth/presentation/widgets/reset_password_cubit_view.dart';

class ResetPasswordView extends StatelessWidget {
  const ResetPasswordView({super.key});

  static const resetPasswordRoute = 'reset-password';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<PasswordResetCubit>(),
      child: const ResetPasswordCubitView(),
    );
  }
}
