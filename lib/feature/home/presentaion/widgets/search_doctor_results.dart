import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/widgets/doctor_list_view.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/search_doctor_cubit/search_doctor_cubit.dart';

class SearchDoctorResults extends StatelessWidget {
  const SearchDoctorResults({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchDoctorCubit, SearchDoctorState>(
      builder: (context, state) {
        if (state is SearchDoctorInitial) {
          return const Center(
            child: Text('Enter at least 2 characters to search'),
          );
        }

        if (state is SearchDoctorLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is SearchDoctorError) {
          return Center(child: Text(state.message));
        }

        if (state is SearchDoctorSuccess) {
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
