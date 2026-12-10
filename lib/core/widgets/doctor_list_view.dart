import 'package:flutter/material.dart';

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
