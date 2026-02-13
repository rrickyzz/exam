import 'dart:developer';

import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class OtpField extends StatelessWidget {
  final FocusNode? focusNode;
  final bool required;
  final int length;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final String? label;
  const OtpField(
      {super.key,
      this.required = true,
      this.validator,
      this.length = 6,
      this.focusNode,
      this.controller,
      this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: label ?? 'Enter OTP',
            style: Theme.of(context).inputDecorationTheme.labelStyle ??
                const TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
            children: required
                ? [
                    TextSpan(
                      text: ' *',
                      style: Theme.of(context)
                              .inputDecorationTheme
                              .labelStyle
                              ?.copyWith(
                                color: AppColors.error,
                              ) ??
                          const TextStyle(
                            color: AppColors.error,
                            fontSize: 16,
                          ),
                    ),
                  ]
                : [],
          ),
        ),
        const SizedBox(height: 8),
        Pinput(
          focusNode: focusNode,
          length: length,
          errorTextStyle: AppTheme.errorPinTextStyle,
          errorPinTheme: AppTheme.errorPinTheme,
          defaultPinTheme: AppTheme.defaultPinTheme,
          focusedPinTheme: AppTheme.focusedPinTheme,
          submittedPinTheme: AppTheme.submittedPinTheme,
          validator: validator,
          pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
          showCursor: true,
          onCompleted: (pin) => log(pin),
        ),
      ],
    );
  }
}
