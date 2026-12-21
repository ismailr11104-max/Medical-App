import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/booking/presentation/cubit/my_appointments/my_appointments_cubit.dart';
import 'package:medical_app/feature/doctor_details/presentation/screens/doctor_details_view.dart';

import 'doctor_list_card.dart';

class DoctorListView extends StatelessWidget {
  final List doctors;

  const DoctorListView({super.key, required this.doctors});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: doctors.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final doctor = doctors[index];
        return DoctorListCard(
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
    );
  }
}
