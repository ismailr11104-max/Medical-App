import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_images.dart';
import 'package:medical_app/feature/auth/presentation/screens/sign_in_view.dart';
import 'package:medical_app/feature/onboarding/presentation/screens/onboarding_view.dart';

import '../../core/services/local_storage_service/shared_preferences.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    executeNavigation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(child: SvgPicture.asset(AppImages.logoApp, width: 150)),
    );
  }

  void executeNavigation() {
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      final bool isOnboardingSeen =
          PrefsManager().getBool('onboarding_seen') ?? false;
      final bool isSignInSeen = PrefsManager().getBool('is_logged_in') ?? false;
      if (!isOnboardingSeen) {
        Navigator.of(context)
            .pushReplacementNamed(OnboardingView.onboardingRouts);
      } else if (!isSignInSeen) {
        Navigator.of(context).pushReplacementNamed(SignInView.signInRouts);
      } else {
        //Navigator Route BottomNavigation
      }
    });
  }
}
