import 'package:exam/core/design_system/app_textfield.dart';
import 'package:exam/core/design_system/appbutton.dart';
import 'package:exam/core/design_system/otp.dart';
import 'package:exam/core/theme/app_dimensions.dart';
import 'package:exam/features/auth/presentation/screens/register1.dart';
import 'package:exam/features/auth/presentation/screens/register2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final FocusNode _otpFocusNode = FocusNode();
  final TextEditingController _otpController = TextEditingController();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _otpFocusNode.requestFocus();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'OTP',
          style: Theme.of(context)
              .textTheme
              .headlineMedium
              ?.copyWith(color: const Color(0XFF1E293B)),
        ),
        leading: IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height -
                MediaQuery.of(context).padding.top,
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.screenHorizontalPadding,
              vertical: AppDimensions.screenVerticalPadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      '''Please check your email or message inbox for the OTP. If you don't see it, check your spam or junk folder.''',
                      style: Theme.of(context).textTheme.labelMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),

                    /// OTP FIELD
                    OtpField(
                      focusNode: _otpFocusNode,
                      validator: (s) {
                        return s == '222222'
                            ? null
                            : 'Double-check that you\'re entering the OTP exactly as received';
                      },
                      label: 'Enter OTP',
                      required: true,
                      controller: _otpController,
                    ),

                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Code is expiring in',
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(fontSize: 12),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Text('300 seconds',
                              style: Theme.of(context)
                                  .textButtonTheme
                                  .style
                                  ?.textStyle
                                  ?.resolve({MaterialState.pressed})?.copyWith(
                                decoration: TextDecoration.none,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: const Color(0XFF1E40AF),
                              )),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    /// NEXT BUTTON
                    AppButton(
                      text: 'Next',
                      onPressed: () {
                        Get.to(const RegisterScreen2());
                      },
                    ),

                    const SizedBox(height: 24),

                    /// RESEND BUTTON
                    TextButton(
                      onPressed: () {
                        // TODO: resend logic
                      },
                      child: Text(
                        'Resend code',
                        style: Theme.of(context)
                            .textButtonTheme
                            .style
                            ?.textStyle
                            ?.resolve({MaterialState.pressed})?.copyWith(
                          decoration: TextDecoration.none,
                          color: const Color(0XFF1E40AF),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
