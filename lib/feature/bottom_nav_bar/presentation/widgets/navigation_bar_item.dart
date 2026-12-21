import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../domain/entities/bottom_navigation_entity.dart';

class NavigationBarItem extends StatelessWidget {
  const NavigationBarItem({
    super.key,
    required this.isSelected,
    required this.item,
  });

  final bool isSelected;
  final BottomNavigationEntity item;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: SvgPicture.asset(
        isSelected ? item.activeIcon : item.nonActiveIcon,
        width: 20,
        height: 20,
      ),
    );
  }
}
