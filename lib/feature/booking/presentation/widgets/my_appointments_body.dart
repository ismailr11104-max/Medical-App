import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/enums/response_status.dart';
import 'package:medical_app/feature/booking/presentation/cubit/my_appointments/my_appointments_cubit.dart';

import 'appointments_error_view.dart';
import 'appointments_list.dart';
import 'appointments_tabs.dart';

class MyAppointmentsBody extends StatelessWidget {
  const MyAppointmentsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyAppointmentsCubit, MyAppointmentsState>(
      builder: (context, state) {
        return Column(
          children: [
            const AppointmentsTabs(),

            Expanded(child: _buildContent(context, state)),
          ],
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, MyAppointmentsState state) {
    switch (state.status) {
      case ResponseStatus.initial:
      case ResponseStatus.loading:
        return const Center(child: CircularProgressIndicator());

      case ResponseStatus.error:
        return AppointmentsErrorView(
          message: state.message ?? 'Something went wrong.',
          onRetry: () {
            context.read<MyAppointmentsCubit>().getMyAppointments();
          },
        );

      case ResponseStatus.success:
        return const AppointmentsList();
    }
  }
}
