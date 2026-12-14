import 'package:flutter/material.dart';
import 'package:medical_app/feature/booking/domain/entities/appointment_entity.dart';

import 'appointment_actions.dart';
import 'appointment_info.dart';

class AppointmentCard extends StatelessWidget {
  final AppointmentEntity appointment;

  const AppointmentCard({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: const Color(0xFFDDEDEA), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppointmentInfo(appointment: appointment),

          const SizedBox(height: 25),

          AppointmentActions(appointment: appointment),
        ],
      ),
    );
  }
}
