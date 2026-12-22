import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/cubit_top_doctor/top_doctor_cubit.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/search_doctor/search_doctor_cubit.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/specialty_doctors/specialty_doctors_cubit.dart';
import 'package:medical_app/feature/home/presentaion/widgets/home_content.dart';
import 'package:medical_app/feature/specialties/presentation/cubit/specialty_cubit.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di<SpecialtyCubit>()..getSpecialties()),
        BlocProvider(create: (_) => di<TopDoctorCubit>()..getTopRatedDoctors()),
        BlocProvider(create: (_) => di<SpecialtyDoctorsCubit>()),
        BlocProvider(create: (_) => di<SearchDoctorCubit>()),
      ],
      child: const HomeContent(),
    );
  }
}
