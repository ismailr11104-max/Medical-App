import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/utils/app_snackbar.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_in_cubit/sign_in_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_in_cubit/sign_in_state.dart';
import 'package:medical_app/feature/auth/presentation/widgets/signin_body.dart';
import 'package:medical_app/feature/home/presentaion/screen/home_view.dart';

class SignInCubitView extends StatelessWidget {
  const SignInCubitView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignInCubit, SignInState>(
      listener: (context, state) {
        if (state is SignInSuccess) {
          AppSnackBar.showSuccess(context, 'Login Successful!');
          Navigator.of(context)
              .pushNamedAndRemoveUntil(HomeView.homeRouts, (route) => false);
        } else if (state is SignInFailure) {
          AppSnackBar.showError(context, state.message);
        }
      },
      builder: (context, state) {
        return SignInBody(isLoading: state is SignInLoading);
      },
    );
  }
}
