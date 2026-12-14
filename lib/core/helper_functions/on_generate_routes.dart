import 'package:flutter/material.dart';
import 'package:medical_app/feature/auth/presentation/screens/reset_password_view.dart';
import 'package:medical_app/feature/auth/presentation/screens/sign_in_view.dart';
import 'package:medical_app/feature/auth/presentation/screens/sign_up_view.dart';
import 'package:medical_app/feature/booking/presentation/screens/my_appointments_view.dart';
import 'package:medical_app/feature/doctor_details/presentation/screens/doctor_details_view.dart';
import 'package:medical_app/feature/doctors/presentation/screens/top_doctor_view.dart';
import 'package:medical_app/feature/home/presentaion/screen/home_view.dart';
import 'package:medical_app/feature/onboarding/presentation/screens/onboarding_view.dart';

Route<dynamic> onGenerateRoutes(RouteSettings settings) {
  switch (settings.name) {
    case OnboardingView.onboardingRouts:
      return MaterialPageRoute(builder: (context) => const OnboardingView());
    case SignInView.signInRouts:
      return MaterialPageRoute(builder: (context) => const SignInView());
    case SignUpView.signUpRouts:
      return MaterialPageRoute(builder: (context) => const SignUpView());
    case ResetPasswordView.resetPasswordRoute:
      return MaterialPageRoute(builder: (context) => const ResetPasswordView());
    case TopDoctorView.topDoctorRoute:
      return MaterialPageRoute(builder: (context) => const TopDoctorView());
    case MyAppointmentsView.appointmentsRouts:
      return MaterialPageRoute(
        builder: (context) => const MyAppointmentsView(),
      );
    case DoctorDetailsView.doctorDetailsRouts:
      final doctorId = settings.arguments as String;
      return MaterialPageRoute(
        builder: (context) => DoctorDetailsView(doctorId: doctorId),
      );
    case HomeView.homeRouts:
      return MaterialPageRoute(builder: (context) => const HomeView());
    default:
      return MaterialPageRoute(builder: (context) => const Scaffold());
  }
}
