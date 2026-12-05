import 'package:flutter/material.dart';
import 'package:medical_app/core/widgets/custom_app_bar.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const homeRouts = 'home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Home'),
      body: Center(
        child: Text(
          'Home View',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
