import 'package:flutter/material.dart';
import 'package:medical_app/feature/home/presentaion/widgets/home_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const homeRouts = 'home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: HomeBody()),
    );
  }
}
