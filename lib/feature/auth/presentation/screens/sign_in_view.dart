import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/core/widgets/custom_app_bar.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_in_cubit/sign_in_cubit.dart';
import 'package:medical_app/feature/auth/presentation/widgets/sign_in_cubit_view.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  static const String signInRouts = 'sign_in';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<SignInCubit>(),
      child: const Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(title: 'Login', showBackButton: false),
        body: SignInCubitView(),
      ),
    );
  }
}
