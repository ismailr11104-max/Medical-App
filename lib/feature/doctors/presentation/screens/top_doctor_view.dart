import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/core/widgets/custom_app_bar.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/cubit_top_doctor/top_doctor_cubit.dart';
import 'package:medical_app/feature/doctors/presentation/widgets/top_doctor_body.dart';

class TopDoctorView extends StatelessWidget {
  const TopDoctorView({super.key});

  static const topDoctorRoute = 'top-doctor-view';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di<TopDoctorCubit>()..getTopRatedDoctors(),
      child: const Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(title: 'Top Doctor'),
        body: SingleChildScrollView(child: TopDoctorBody()),
      ),
    );
  }
}
