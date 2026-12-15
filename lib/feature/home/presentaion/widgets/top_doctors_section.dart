import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/widgets/doctor_card.dart';
import 'package:medical_app/feature/booking/presentation/cubit/my_appointments/my_appointments_cubit.dart';
import 'package:medical_app/feature/doctor_details/presentation/screens/doctor_details_view.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/cubit_top_doctor/top_doctor_cubit.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/doctor_state.dart';
import 'package:medical_app/feature/doctors/presentation/screens/top_doctor_view.dart';

import 'section_header.dart';

class TopDoctorsSection extends StatelessWidget {
  const TopDoctorsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Top Doctor',
          onActionTap: () {
            Navigator.of(context).pushNamed(TopDoctorView.topDoctorRoute);
          },
        ),
        const SizedBox(height: 8),

        BlocBuilder<TopDoctorCubit, TopDoctorState>(
          builder: (context, state) {
            if (state is DoctorLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is TopDoctorError) {
              return Center(child: Text(state.message));
            }

            if (state is TopDoctorSuccess) {
              final doctors = state.doctors;

              if (doctors.isEmpty) {
                return const Center(child: Text('No doctors available'));
              }

              return SizedBox(
                height: 163,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: doctors.length < 5 ? doctors.length : 5,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final doctor = doctors[index];
                    return DoctorCard(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: context.read<MyAppointmentsCubit>(),
                              child: DoctorDetailsView(doctorId: doctor.id),
                            ),
                          ),
                        );
                      },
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
