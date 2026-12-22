import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/specialty_doctors/specialty_doctors_cubit.dart';
import 'package:medical_app/feature/home/presentaion/widgets/section_header.dart';
import 'package:medical_app/feature/specialties/domain/entities/specialty_entity.dart';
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
          listener: (context, state) {
            if (state is SpecialtySuccess) {
              final List<SpecialtyEntity> specialties =
                  List<SpecialtyEntity>.of(state.specialties);

              if (specialties.isEmpty) return;

              final generalMedicine = specialties.firstWhere(
                (specialty) =>
                    specialty.name.toLowerCase() == 'general medicine',
                orElse: () => specialties.first,
              );

              context.read<SpecialtyDoctorsCubit>().getDoctorsBySpecialty(
                generalMedicine.id,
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
                        context
                            .read<SpecialtyDoctorsCubit>()
                            .getDoctorsBySpecialty(specialty.id);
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
