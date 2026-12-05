import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/utils/app_snackbar.dart'; // عدّل المسار حسب مجلدك
import 'package:medical_app/feature/auth/presentation/cubit/sign_up_cubit/sign_up_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_up_cubit/sign_up_state.dart';
import 'package:medical_app/feature/auth/presentation/widgets/sign_up_body.dart';

class SignUpCubitView extends StatelessWidget {
  const SignUpCubitView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          AppSnackBar.showSuccess(context, 'Sign Up Successful!');
          Navigator.pop(context);
        } else if (state is SignUpFailure) {
          AppSnackBar.showError(context, state.message);
        }
      },
      builder: (context, state) {
        return SignUpBody(isLoading: state is SignUpLoading);
      },
    );
  }
}
