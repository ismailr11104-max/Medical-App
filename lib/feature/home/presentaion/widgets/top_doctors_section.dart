import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/widgets/doctor_card.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/doctor_cubit.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/doctor_state.dart';

import 'section_header.dart';

class TopDoctorsSection extends StatelessWidget {
  const TopDoctorsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: 'Top Doctor', onActionTap: () {}),
        const SizedBox(height: 8),

        BlocBuilder<DoctorCubit, DoctorState>(
          builder: (context, state) {
            if (state is DoctorLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is DoctorError) {
              return Center(child: Text(state.message));
            }

            if (state is DoctorSuccess) {
              final doctors = state.doctors;

              if (doctors.isEmpty) {
                return const Center(child: Text('No doctors available'));
              }

              return SizedBox(
                height: 163,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: doctors.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final doctor = doctors[index];
                    return DoctorCard(
                      name: doctor.fullName,
                      specialty: doctor.jobTitle ?? '',
                      rating: doctor.rating?.toString() ?? '0',
                      distance: '800m away',
                      imageUrl: doctor.avatarUrl,
                    );
                  },
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
