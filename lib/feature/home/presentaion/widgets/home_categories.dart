import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/doctor_cubit.dart';
import 'package:medical_app/feature/home/presentaion/widgets/section_header.dart';
import 'package:medical_app/feature/specialties/presentation/cubit/specialty_cubit.dart';
import 'package:medical_app/feature/specialties/presentation/cubit/specialty_state.dart';

import 'category_item.dart';
import 'specialty_doctors.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: 'Specialties', onActionTap: () {}),

        BlocConsumer<SpecialtyCubit, SpecialtyState>(
          listenWhen: (previous, current) {
            if (current is! SpecialtySuccess) return false;

            if (current.specialties.isEmpty) return false;

            if (previous is SpecialtySuccess &&
                previous.specialties.isNotEmpty) {
              return previous.specialties.first.id !=
                  current.specialties.first.id;
            }

            return true;
          },
          listener: (context, state) {
            if (state is SpecialtySuccess) {
              context.read<DoctorCubit>().getDoctorsBySpecialty(
                state.specialties.first.id,
              );
            }
          },
          builder: (context, state) {
            if (state is SpecialtyLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is SpecialtyError) {
              return Center(child: Text(state.message));
            }

            if (state is SpecialtySuccess) {
              final specialties = state.specialties;

              if (specialties.isEmpty) {
                return const Center(child: Text('No specialties available'));
              }

              return SizedBox(
                height: 100,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: specialties.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    final specialty = specialties[index];

                    return CategoryItem(
                      onTap: () {
                        context.read<DoctorCubit>().getDoctorsBySpecialty(
                          specialty.id,
                        );
                      },
                      title: specialty.name,
                      image: specialty.imageUrl ?? '',
                    );
                  },
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),

        const SizedBox(height: 16),

        const SpecialtyDoctors(),
      ],
    );
  }
}

}
