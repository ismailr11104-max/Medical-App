import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/core/widgets/custom_app_bar.dart';
import 'package:medical_app/feature/doctor_details/presentation/cubit/doctor_details_cubit.dart';
import 'package:medical_app/feature/doctor_details/presentation/widgets/doctor_details_view_cubit.dart';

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

  void _bookAppointment() {
    if (selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an appointment time')),
      );
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          di<DoctorDetailsCubit>()..getDoctorDetails(widget.doctorId),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: const CustomAppBar(title: 'Doctor Detail'),
        body: DoctorDetailsViewCubit(
          selectedDate: selectedDate,
          selectedTime: selectedTime,
          onDateSelected: _onDateSelected,
          onTimeSelected: _onTimeSelected,
          onBookAppointment: _bookAppointment,
        ),
      ),
    );
  }
}
