import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/core/widgets/custom_button.dart';
import 'package:medical_app/feature/booking/domain/entities/appointment_entity.dart';
import 'package:medical_app/feature/booking/presentation/cubit/my_appointments/my_appointments_cubit.dart';

class AppointmentActions extends StatelessWidget {
  final AppointmentEntity appointment;

  const AppointmentActions({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    if (appointment.status != 'pending' && appointment.status != 'confirmed') {
      return const SizedBox.shrink();
    }

    return SizedBox(
      width: double.infinity,
      height: 48,
      child: CustomButton(
        text: 'Cancel',
        onPressed: () => _showCancelDialog(context),
      ),
    );
  }

  void _showCancelDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Cancel Appointment'),
          content: const Text(
            'Are you sure you want to cancel this appointment?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('No'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                context.read<MyAppointmentsCubit>().cancelAppointment(
                  appointment.id,
                );
              },
              child: Text(
                'Yes, Cancel',
                style: AppTextStyles.semiBold14.copyWith(
                  color: AppColors.error,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
