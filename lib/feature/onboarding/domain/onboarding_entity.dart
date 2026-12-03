import 'package:medical_app/core/utils/app_images.dart';

class OnboardingEntity {
  final String image;
  final String title;

  const OnboardingEntity({required this.image, required this.title});

  static List<OnboardingEntity> itemOnboarding = [
    OnboardingEntity(
      image: AppImages.onboardingImage1,
      title: 'Consult only with a doctor\nyou trust',
    ),
    OnboardingEntity(
      image: AppImages.onboardingImage2,
      title: 'Find a lot of specialist\ndoctors in one place',
    ),
    OnboardingEntity(
      image: AppImages.onboardingImage3,
      title: 'Get connect our Online\nConsultation',
    ),
  ];
}
