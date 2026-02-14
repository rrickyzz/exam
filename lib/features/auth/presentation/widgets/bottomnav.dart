import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/core/theme/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).bottomNavigationBarTheme;

    return Container(
      color: Colors.white,
      height: 80,
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.screenHorizontalPadding,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            icon: 'assets/images/home.svg',
            label: 'Home',
            isSelected: currentIndex == 0,
            theme: theme,
            onTap: () => onTap(0),
          ),
          _NavItem(
            icon: 'assets/images/video.svg',
            label: 'Videos',
            isSelected: currentIndex == 1,
            theme: theme,
            onTap: () => onTap(1),
          ),

          /// Center Button
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: GestureDetector(
              onTap: () => onTap(2),
              child: SvgPicture.asset(
                'assets/images/new.svg',
                height: 33,
              ),
            ),
          ),

          _NavItem(
            icon: 'assets/images/message.svg',
            label: 'Messages',
            isSelected: currentIndex == 3,
            showBadge: true,
            theme: theme,
            onTap: () => onTap(3),
          ),
          _NavItem(
            icon: 'assets/images/account.svg',
            label: 'Account',
            isSelected: currentIndex == 4,
            theme: theme,
            onTap: () => onTap(4),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String icon;
  final String label;
  final bool isSelected;
  final bool showBadge;
  final BottomNavigationBarThemeData theme;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.theme,
    required this.onTap,
    this.showBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle =
        isSelected ? theme.selectedLabelStyle : theme.unselectedLabelStyle;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              SvgPicture.asset(
                icon,
                height: 18,
              ),
              if (showBadge)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(label, style: textStyle),
        ],
      ),
    );
  }
}
