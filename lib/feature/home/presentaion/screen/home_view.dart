import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/core/widgets/custom_search_field.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/doctor_cubit.dart';
import 'package:medical_app/feature/home/presentaion/widgets/home_banner..dart';
import 'package:medical_app/feature/home/presentaion/widgets/home_categories.dart';
import 'package:medical_app/feature/home/presentaion/widgets/top_doctors_section.dart';
import 'package:medical_app/feature/specialties/presentation/cubit/specialty_cubit.dart';

import '../widgets/home_header.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const homeRouts = 'home';

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di<DoctorCubit>()..getTopRatedDoctors()),
        BlocProvider(create: (_) => di<SpecialtyCubit>()..getSpecialties()),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  SizedBox(height: 16),
                  HomeHeader(),
                  SizedBox(height: 18),
                  CustomSearchField(),
                  SizedBox(height: 16),
                  HomeCategories(),
                  SizedBox(height: 18),
                  HomeBanner(),
                  SizedBox(height: 12),
                  TopDoctorsSection(),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
