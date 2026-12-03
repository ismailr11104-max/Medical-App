import 'package:flutter/material.dart';
import 'package:medical_app/core/services/local_storage_service/shared_preferences.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/feature/auth/presentation/screens/sign_in_view.dart';
import 'package:medical_app/feature/onboarding/domain/onboarding_entity.dart';
import 'package:medical_app/feature/onboarding/presentation/Widgets/onboarding_page_item.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  static const onboardingRouts = 'onboarding_view';

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController pageController = PageController();

  int currentIndex = 0;

  final items = OnboardingEntity.itemOnboarding;

  Future<void> finishOnboarding() async {
    await PrefsManager().setBool('onboarding_seen', true);

    if (!mounted) return;

    Navigator.of(context).pushReplacementNamed(SignInView.signInRouts);
  }

  void nextPage() {
    if (currentIndex < items.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      finishOnboarding();
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              controller: pageController,
              itemCount: items.length,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return OnboardingPageItem(entity: items[index]);
              },
            ),

            if (currentIndex != items.length - 1)
              Positioned(
                top: 12,
                right: 20,
                child: TextButton(
                  onPressed: finishOnboarding,
                  child: Text(
                    'Skip',
                    style: AppTextStyles.medium14.copyWith(
                      color: Color(0xFFA1A8B0),
                    ),
                  ),
                ),
              ),

            Positioned(
              bottom: 40,
              left: 40,
              right: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmoothPageIndicator(
                    controller: pageController,
                    count: items.length,
                    effect: ExpandingDotsEffect(
                      activeDotColor: AppColors.primary,
                      dotColor: AppColors.primary.withOpacity(0.3),
                      dotHeight: 4,
                      dotWidth: 12,
                      expansionFactor: 1.5,
                      spacing: 4,
                    ),
                  ),

                  GestureDetector(
                    onTap: nextPage,
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        currentIndex == items.length - 1
                            ? Icons.check
                            : Icons.arrow_forward,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
