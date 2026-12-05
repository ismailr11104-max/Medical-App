import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/core/widgets/custom_app_bar.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_up_cubit/sign_up_cubit.dart';
import 'package:medical_app/feature/auth/presentation/widgets/sign_up_cubit_view.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  static const String signUpRouts = 'sign_up';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<SignUpCubit>(),
      child: const Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(title: 'Sign Up'),
        body: SignUpCubitView(),
      ),
    );
  }
}
