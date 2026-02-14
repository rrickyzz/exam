import 'package:exam/core/design_system/app_textfield.dart';
import 'package:exam/core/design_system/appbutton.dart';
import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/core/theme/app_dimensions.dart';
import 'package:exam/core/utils/validator.dart';
import 'package:exam/features/auth/presentation/providers/auth_provider.dart';
import 'package:exam/features/auth/presentation/screens/login.dart';
import 'package:exam/features/auth/presentation/widgets/agreement.dart';
import 'package:exam/features/auth/presentation/widgets/checklist.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class RegisterScreen2 extends StatefulWidget {
  const RegisterScreen2({super.key});

  @override
  State<RegisterScreen2> createState() => _RegisterScreen2State();
}

class _RegisterScreen2State extends State<RegisterScreen2> {
  final _formKey = GlobalKey<FormState>();
  late AuthProvider provider;
  void _authListener() {
    if (provider.errorMessage != null) {
      Get.snackbar(
        "Error",
        provider.errorMessage!,
        backgroundColor: AppColors.error,
        colorText: Colors.white,
      );

      provider.clearError();
    }
  }

  @override
  void initState() {
    super.initState();
    provider = context.read<AuthProvider>();

    provider.addListener(_authListener);

    provider.addListener(() {
      if (provider.errorMessage != null) {
        Get.snackbar(
          "Error",
          provider.errorMessage!,
          backgroundColor: AppColors.error,
          colorText: Colors.white,
        );

        provider.clearError();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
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
                child: Form(
                  key: _formKey, // ✅ now stays the same across rebuilds
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Create Password',
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                          const SizedBox(height: 24),
                          AppTextField(
                            obscureText: true,
                            label: 'Password',
                            validator: Validators.password,
                            controller: provider.passwordController,
                            hintText: 'Enter your password here',
                          ),
                          const SizedBox(height: 32),
                          // Use Consumer to avoid rebuilding TextField
                          Consumer<AuthProvider>(
                            builder: (_, provider, __) => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Checklist(
                                    text: 'Minimum length: 8 characters',
                                    value: provider.hasMinLength),
                                Checklist(
                                    text: '1 uppercase letter',
                                    value: provider.hasUppercase),
                                Checklist(
                                    text: 'Alphanumeric',
                                    value: provider.hasAlphanumeric),
                                Checklist(
                                    text: 'Contains Special Character',
                                    value: provider.hasSpecialChar),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),
                          AppButton(
                            text: 'Sign Up',
                            onPressed: () {
                              if (_formKey.currentState?.validate() == true) {
                                provider.register();
                              }
                            },
                          ),
                          const SizedBox(height: 16),
                          AgreementSection(),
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
                            child: const Text('Sign In'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        if (provider.isLoading)
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.5),
            ),
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
      ],
    );
  }
}
