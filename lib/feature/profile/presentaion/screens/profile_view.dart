import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/feature/auth/presentation/cubit/session_auth/session_cubit.dart';
import 'package:medical_app/feature/profile/presentaion/cubit/profile_cubit.dart';
import 'package:medical_app/feature/profile/presentaion/widgets/profile_body.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di<ProfileCubit>()..getProfile()),
        BlocProvider(create: (context) => di<SessionCubit>()),
      ],
      child: Scaffold(body: ProfileBody()),
    );
  }
}
