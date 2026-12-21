import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/doctor_details_cubit.dart';
import 'doctor_details_body.dart';

class DoctorDetailsViewCubit extends StatelessWidget {
  final DateTime selectedDate;
  final String? selectedTime;
  final List<String> bookedTimes;

  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<String> onTimeSelected;

  final VoidCallback onBookAppointment;
  final VoidCallback onChatPressed;

  const DoctorDetailsViewCubit({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    required this.onDateSelected,
    required this.onTimeSelected,
    required this.onBookAppointment,
    required this.onChatPressed,
    required this.bookedTimes,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoctorDetailsCubit, DoctorDetailsState>(
      builder: (context, state) {
        if (state is DoctorDetailsLoading) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF199A8E)),
          );
        }

        if (state is DoctorDetailsError) {
          return Center(child: Text(state.message));
        }

        if (state is DoctorDetailsSuccess) {
          return DoctorDetailsBody(
            doctor: state.doctor,
            selectedDate: selectedDate,
            selectedTime: selectedTime,
            onDateSelected: onDateSelected,
            onTimeSelected: onTimeSelected,
            onBookAppointment: onBookAppointment,
            onChatPressed: onChatPressed,
            bookedTimes: bookedTimes,
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
