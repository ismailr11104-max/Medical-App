import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/core/widgets/custom_search_field.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/cubit_top_doctor/top_doctor_cubit.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/doctor_cubit.dart';
import 'package:medical_app/feature/home/presentaion/widgets/home_banner..dart';
import 'package:medical_app/feature/home/presentaion/widgets/home_categories.dart';
import 'package:medical_app/feature/home/presentaion/widgets/home_header.dart';
import 'package:medical_app/feature/home/presentaion/widgets/top_doctors_section.dart';
import 'package:medical_app/feature/specialties/presentation/cubit/specialty_cubit.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di<SpecialtyCubit>()..getSpecialties()),
        BlocProvider(create: (_) => di<TopDoctorCubit>()..getTopRatedDoctors()),
        BlocProvider(create: (_) => di<DoctorCubit>()),
      ],
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 16),
                const HomeHeader(),
                const SizedBox(height: 18),
                const CustomSearchField(
                  hintText: 'Search doctor, drugs, articles...',
                ),
                const SizedBox(height: 18),
                const TopDoctorsSection(),
                const SizedBox(height: 12),
                const HomeBanner(),
                const SizedBox(height: 16),
                const HomeCategories(),
                const SizedBox(height: 20),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
