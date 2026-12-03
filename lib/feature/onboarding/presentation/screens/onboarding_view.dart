import 'package:flutter/material.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  static const onboardingRouts = 'onboarding_view';

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Onboarding View')));
  }
}
