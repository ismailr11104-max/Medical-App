import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/utils/app_snackbar.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_in_cubit/sign_in_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_in_cubit/sign_in_state.dart';
import 'package:medical_app/feature/auth/presentation/cubit/social_cubit/social_auth_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/social_cubit/social_auth_state.dart';
import 'package:medical_app/feature/auth/presentation/widgets/signin_body.dart';
import 'package:medical_app/feature/bottom_nav_bar/presentation/screens/main_navigation_view.dart';

class SignInCubitView extends StatelessWidget {
  const SignInCubitView({super.key});

  void _navigateToHome(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      MainNavigationView.navigationRoute,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<SignInCubit, SignInState>(
          listener: (context, state) {
            if (state is SignInSuccess) {
              AppSnackBar.showSuccess(context, 'Login Successful!');
              _navigateToHome(context);
            } else if (state is SignInFailure) {
              AppSnackBar.showError(context, state.message);
            }
          },
        ),
        BlocListener<SocialAuthCubit, SocialAuthState>(
          listener: (context, state) {
            if (state is SocialAuthSuccess) {
              AppSnackBar.showSuccess(context, 'Google Login Successful!');
              _navigateToHome(context);
            } else if (state is SocialAuthFailure) {
              AppSnackBar.showError(context, state.failure.message);
            }
          },
        ),
      ],
      child: BlocBuilder<SignInCubit, SignInState>(
        builder: (context, state) {
          return SignInBody(isLoading: state is SignInLoading);
        },
      ),
    );
  }
}
