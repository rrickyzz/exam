import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppTabItem extends StatelessWidget {
  final String assetPath;
  final String label;
  const AppTabItem({super.key, required this.assetPath, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          assetPath,
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: Theme.of(context).tabBarTheme.labelStyle,
        ),
      ],
    );
  }
}
