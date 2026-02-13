import 'package:flutter/material.dart';

class Checklist extends StatelessWidget {
  final String text;
  final bool value;
  const Checklist({super.key, required this.text, required this.value});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Icon(
          value ? Icons.check : Icons.check,
          color: value ? const Color(0XFF1E40AF) : const Color(0XFFE2E8F0),
        ),
        const SizedBox(width: 16),
        Text(
          text,
          style: Theme.of(context).textTheme.displaySmall,
        ),
      ],
    );
  }
}
