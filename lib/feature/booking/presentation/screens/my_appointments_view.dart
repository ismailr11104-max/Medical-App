import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/core/widgets/custom_app_bar.dart';
import 'package:medical_app/feature/booking/presentation/cubit/my_appointments/my_appointments_cubit.dart';
import 'package:medical_app/feature/booking/presentation/widgets/my_appointments_body.dart';

class MyAppointmentsView extends StatelessWidget {
  const MyAppointmentsView({super.key});

  static const String appointmentsRouts = 'my_appointments';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di<MyAppointmentsCubit>()..getMyAppointments(),
      child: const Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(title: 'Bookings'),
        body: SafeArea(child: MyAppointmentsBody()),
      ),
    );
  }
}
