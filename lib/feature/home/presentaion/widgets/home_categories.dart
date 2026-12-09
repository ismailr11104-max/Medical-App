import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/specialties/presentation/cubit/specialty_cubit.dart';
import 'package:medical_app/feature/specialties/presentation/cubit/specialty_state.dart';

import 'category_item.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SpecialtyCubit, SpecialtyState>(
      builder: (context, state) {
        if (state is SpecialtyLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is SpecialtyError) {
          return Center(child: Text(state.message));
        }

        if (state is SpecialtySuccess) {
          final specialties = state.specialties;

          return SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: specialties.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                final specialty = specialties[index];
                return CategoryItem(
                  title: specialty.name,
                  image: specialty.imageUrl ?? '',
                );
              },
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
