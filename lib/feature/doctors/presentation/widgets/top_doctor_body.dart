import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/widgets/doctor_list_view.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/cubit_top_doctor/top_doctor_cubit.dart';

class TopDoctorBody extends StatelessWidget {
  const TopDoctorBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: BlocBuilder<TopDoctorCubit, TopDoctorState>(
        builder: (context, state) {
          if (state is TopDoctorLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (state is TopDoctorError) {
            return _ErrorView(
              message: state.message,
              onRetry: () =>
                  context.read<TopDoctorCubit>().getTopRatedDoctors(),
            );
          }

          if (state is TopDoctorSuccess) {
            if (state.doctors.isEmpty) {
              return const Center(child: Text('No doctors available'));
            }

            return DoctorListView(doctors: state.doctors);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message),
          const SizedBox(height: 12),
          TextButton(onPressed: onRetry, child: const Text('Try Again')),
        ],
      ),
    );
  }
}
