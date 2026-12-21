import 'package:medical_app/core/utils/app_images.dart';

class BottomNavigationEntity {
  final String activeIcon;
  final String nonActiveIcon;

  const BottomNavigationEntity({
    required this.activeIcon,
    required this.nonActiveIcon,
  });
}

const List<BottomNavigationEntity> bottomNavigationItems = [
  BottomNavigationEntity(
    activeIcon: AppImages.homeActive,
    nonActiveIcon: AppImages.homeNon,
  ),
  BottomNavigationEntity(
    activeIcon: AppImages.messageActive,
    nonActiveIcon: AppImages.messageNon,
  ),
  BottomNavigationEntity(
    activeIcon: AppImages.bookingActive,
    nonActiveIcon: AppImages.bookingNon,
  ),
  BottomNavigationEntity(
    activeIcon: AppImages.profileActive,
    nonActiveIcon: AppImages.profileNon,
  ),
];
