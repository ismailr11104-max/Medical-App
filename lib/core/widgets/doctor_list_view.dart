import 'package:flutter/material.dart';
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
            Navigator.of(context).pushNamed(
              DoctorDetailsView.doctorDetailsRouts,
              arguments: doctor.id,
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
