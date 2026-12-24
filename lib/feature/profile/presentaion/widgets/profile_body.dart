import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_images.dart';
import 'package:medical_app/feature/profile/presentaion/widgets/profile_cubit_consumer.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryGradientEnd, AppColors.primary],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -40,
            right: -60,
            child: SvgPicture.asset(
              AppImages.component,
              width: 280,
              colorFilter: ColorFilter.mode(
                AppColors.background.withValues(alpha: 0.12),
                BlendMode.srcIn,
              ),
            ),
          ),
          const SafeArea(bottom: false, child: ProfileBlocConsumer()),
        ],
      ),
    );
  }
}
