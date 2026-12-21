import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/widgets/doctor_list_view.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/doctor_cubit.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/doctor_state.dart';

class SpecialtyDoctors extends StatelessWidget {
  const SpecialtyDoctors({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoctorCubit, DoctorState>(
      builder: (context, state) {
        if (state is DoctorLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is DoctorError) {
          return Center(child: Text(state.message));
        }

        if (state is DoctorSuccess) {
          if (state.doctors.isEmpty) {
            return const Center(child: Text('No doctors found'));
          }
          return DoctorListView(doctors: state.doctors);
        }

        return const SizedBox.shrink();
      },
    );
  }
}
