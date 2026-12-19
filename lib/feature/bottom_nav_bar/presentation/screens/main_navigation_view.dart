import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/feature/booking/presentation/cubit/my_appointments/my_appointments_cubit.dart';
import 'package:medical_app/feature/booking/presentation/screens/my_appointments_view.dart';
import 'package:medical_app/feature/home/presentaion/screen/home_view.dart';
import 'package:medical_app/feature/messages/presentaion/message_view.dart';
import 'package:medical_app/feature/profile/presentaion/screens/profile_view.dart';

import '../cubit/navigation_cubit.dart';
import '../widgets/custom_bottom_navigation_bar.dart';

class MainNavigationView extends StatelessWidget {
  const MainNavigationView({super.key});

  static const String navigationRoute = 'main_navigation';

  final List<Widget> _pages = const [
    HomeView(),
    MessageView(),
    MyAppointmentsView(),
    ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => NavigationCubit()),
        BlocProvider(
          create: (_) => di<MyAppointmentsCubit>()..getMyAppointments(),
        ),
      ],
      child: BlocBuilder<NavigationCubit, int>(
        builder: (context, currentIndex) {
          return Scaffold(
            body: IndexedStack(index: currentIndex, children: _pages),
            bottomNavigationBar: CustomBottomNavigationBar(
              selectedIndex: currentIndex,
              onItemTapped: (index) {
                context.read<NavigationCubit>().changeTab(index);
                if (index == 2) {
                  context.read<MyAppointmentsCubit>().getMyAppointments();
                }
              },
            ),
          );
        },
      ),
    );
  }
}
