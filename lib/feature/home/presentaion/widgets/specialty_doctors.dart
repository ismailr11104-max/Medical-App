import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/widgets/doctor_list_view.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/specialty_doctors/specialty_doctors_cubit.dart';

class SpecialtyDoctors extends StatelessWidget {
  const SpecialtyDoctors({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SpecialtyDoctorsCubit, SpecialtyDoctorsState>(
      builder: (context, state) {
        if (state is SpecialtyDoctorsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is SpecialtyDoctorsError) {
          return Center(child: Text(state.message));
        }

        if (state is SpecialtyDoctorsSuccess) {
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
