import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/core/widgets/custom_app_bar.dart';
import 'package:medical_app/feature/booking/presentation/cubit/booking_cubit.dart';
import 'package:medical_app/feature/doctor_details/presentation/cubit/doctor_details_cubit.dart';
import 'package:medical_app/feature/doctor_details/presentation/widgets/doctor_details_view_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DoctorDetailsView extends StatefulWidget {
  final String doctorId;

  const DoctorDetailsView({super.key, required this.doctorId});

  static const String doctorDetailsRouts = 'doctor_details';

  @override
  State<DoctorDetailsView> createState() => _DoctorDetailsViewState();
}

class _DoctorDetailsViewState extends State<DoctorDetailsView> {
  DateTime selectedDate = DateTime.now();
  String? selectedTime;

  void _onDateSelected(DateTime date) {
    setState(() {
      selectedDate = date;
      selectedTime = null;
    });
  }

  void _onTimeSelected(String time) {
    setState(() {
      selectedTime = time;
    });
  }

  void _bookAppointment(BuildContext providerContext) {
    if (selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an appointment time')),
      );
      return;
    }

    final patientId = Supabase.instance.client.auth.currentUser?.id;

    if (patientId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please sign in to book an appointment')),
      );
      return;
    }

    providerContext.read<BookingCubit>().createAppointment(
      doctorId: widget.doctorId,
      patientId: patientId,
      appointmentDate: selectedDate,
      appointmentTime: selectedTime!,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              di<DoctorDetailsCubit>()..getDoctorDetails(widget.doctorId),
        ),
        BlocProvider(create: (_) => di<BookingCubit>()),
      ],
      child: Builder(
        builder: (providerContext) {
          return BlocListener<BookingCubit, BookingState>(
            listener: (context, state) {
              if (state is BookingSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Appointment booked successfully'),
                    backgroundColor: Colors.green,
                  ),
                );
              }

              if (state is BookingError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: Scaffold(
              backgroundColor: Colors.white,
              appBar: const CustomAppBar(title: 'Doctor Detail'),
              body: DoctorDetailsViewCubit(
                selectedDate: selectedDate,
                selectedTime: selectedTime,
                onDateSelected: _onDateSelected,
                onTimeSelected: _onTimeSelected,
                onBookAppointment: () {
                  _bookAppointment(providerContext);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
