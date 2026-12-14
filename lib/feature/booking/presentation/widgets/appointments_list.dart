import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/booking/presentation/cubit/my_appointments/my_appointments_cubit.dart';
import 'package:medical_app/feature/booking/presentation/widgets/appointment_card.dart';
import 'package:medical_app/feature/booking/presentation/widgets/appointments_empty_view.dart';

class AppointmentsList extends StatelessWidget {
  const AppointmentsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyAppointmentsCubit, MyAppointmentsState>(
      builder: (context, state) {
        final appointments = state.filteredAppointments;

        if (appointments.isEmpty) {
          return const AppointmentsEmptyView();
        }

        return RefreshIndicator(
          onRefresh: () async {
            await context.read<MyAppointmentsCubit>().getMyAppointments();
          },
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: appointments.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return AppointmentCard(appointment: appointments[index]);
            },
          ),
        );
      },
    );
  }
}
