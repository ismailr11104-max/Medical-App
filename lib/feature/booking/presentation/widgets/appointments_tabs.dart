import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/feature/booking/presentation/cubit/my_appointments/my_appointments_cubit.dart';

import '../../../../core/enums/appointments_tap.dart';

class AppointmentsTabs extends StatelessWidget {
  const AppointmentsTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyAppointmentsCubit, MyAppointmentsState>(
      buildWhen: (previous, current) =>
          previous.selectedTab != current.selectedTab,
      builder: (context, state) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          height: 55,
          decoration: BoxDecoration(
            color: AppColors.lightPrimary,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Row(
            children: [
              _buildTab(
                context: context,
                title: 'Upcoming',
                tab: AppointmentTab.upcoming,
                selectedTab: state.selectedTab,
              ),
              _buildTab(
                context: context,
                title: 'Completed',
                tab: AppointmentTab.completed,
                selectedTab: state.selectedTab,
              ),
              _buildTab(
                context: context,
                title: 'Canceled',
                tab: AppointmentTab.canceled,
                selectedTab: state.selectedTab,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTab({
    required BuildContext context,
    required String title,
    required AppointmentTab tab,
    required AppointmentTab selectedTab,
  }) {
    final isSelected = selectedTab == tab;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          context.read<MyAppointmentsCubit>().changeTab(tab);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style:
                (isSelected
                        ? AppTextStyles.semiBold14
                        : AppTextStyles.regular14)
                    .copyWith(
                      color: isSelected
                          ? AppColors.background
                          : AppColors.textPrimary,
                    ),
          ),
        ),
      ),
    );
  }
}
