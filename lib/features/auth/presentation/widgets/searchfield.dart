import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Searchfield extends StatelessWidget {
  const Searchfield({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoTextField(
      decoration: BoxDecoration(
        color: Theme.of(context).inputDecorationTheme.fillColor,
        borderRadius: BorderRadius.circular(12),
      ),
      placeholder: 'Search',
      prefix: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 4.0),
        child: SvgPicture.asset(
          'assets/images/search.svg',
          colorFilter: ColorFilter.mode(
              Theme.of(context).inputDecorationTheme.hintStyle?.color ??
                  Colors.grey,
              BlendMode.srcIn),
        ),
      ),
      placeholderStyle: Theme.of(context).inputDecorationTheme.hintStyle,
    );
  }
}
