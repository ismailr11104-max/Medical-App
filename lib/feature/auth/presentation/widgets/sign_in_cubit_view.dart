import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Login Successful!'),
              backgroundColor: Color(0xFF199A8E),
            ),
          );
          Navigator.of(context)
              .pushNamedAndRemoveUntil(HomeView.homeRouts, (route) => false);
        } else if (state is SignInFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        return SignInBody(isLoading: state is SignInLoading);
      },
    );
  }
}
