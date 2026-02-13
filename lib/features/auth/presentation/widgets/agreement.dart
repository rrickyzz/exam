import 'package:flutter/material.dart';

class AgreementSection extends StatelessWidget {
  const AgreementSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: true,
          onChanged: (value) {},
        ),
        const SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              text: 'I have read and agree to the ',
              style: Theme.of(context).textTheme.labelMedium,
              children: [
                TextSpan(
                  text: 'Terms of use, Privacy Policy, Community Guidelines, ',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: const Color(0XFF1E40AF),
                      ),
                ),
                TextSpan(
                  text: 'and ',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                TextSpan(
                  text: 'Cookie Policy.',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: const Color(0XFF1E40AF),
                      ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
