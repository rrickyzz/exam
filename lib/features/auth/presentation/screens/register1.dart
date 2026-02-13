import 'package:exam/core/design_system/app_textfield.dart';
import 'package:exam/core/design_system/appbutton.dart';
import 'package:exam/core/theme/app_dimensions.dart';
import 'package:exam/core/utils/validator.dart';
import 'package:exam/features/auth/presentation/providers/auth_provider.dart';
import 'package:exam/features/auth/presentation/screens/login.dart';
import 'package:exam/features/auth/presentation/screens/otp.dart';
import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';

class RegisterScreen1 extends StatelessWidget {
  const RegisterScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();

    final provider = context.watch<AuthProvider>();
    return Scaffold(
        resizeToAvoidBottomInset: true,
        body: SafeArea(
            child: SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height -
                MediaQuery.of(context).padding.top,
            padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.screenHorizontalPadding,
                vertical: AppDimensions.screenVerticalPadding),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sign Up',
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      const SizedBox(height: 24),
                      AppTextField(
                          validator: Validators.email,
                          label: 'Mobile number or Email',
                          controller: provider.emailController,
                          hintText: 'Enter Mobile number or Email'),
                      const SizedBox(height: 32),
                      AppButton(
                          text: 'Next',
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              Get.to(() => const OtpScreen());
                            }
                          }),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account?',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      TextButton(
                          onPressed: () {
                            Get.to(() => const LoginScreen());
                          },
                          child: const Text(
                            'Sign In',
                          ))
                    ],
                  )
                ],
              ),
            ),
          ),
        )));
  }
}
