import 'package:exam/core/design_system/app_textfield.dart';
import 'package:exam/core/design_system/appbutton.dart';
import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/core/theme/app_dimensions.dart';
import 'package:exam/core/utils/validator.dart';
import 'package:exam/features/auth/presentation/providers/auth_provider.dart';
import 'package:exam/features/auth/presentation/screens/register1.dart';
import 'package:exam/features/auth/presentation/widgets/agreement.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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
    provider = context.read<AuthProvider>();

    provider.addListener(_authListener);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AuthProvider>();

    if (provider.errorMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.snackbar(
          "Error",
          provider.errorMessage ?? '',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );

        // Clear error after showing it (important!)
        provider.errorMessage = null;
      });
    }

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
                  key: _formKey, // ✅ stays the same across rebuilds
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Log In',
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                          const SizedBox(height: 24),
                          AppTextField(
                            validator: Validators.email,
                            label: 'Mobile number or Email',
                            controller: provider.emailController,
                            hintText: 'Enter Mobile number or Email',
                          ),
                          const SizedBox(height: 16),
                          AppTextField(
                            validator: Validators.password,
                            label: 'Password',
                            controller: provider.passwordController,
                            hintText: 'Enter Password',
                            obscureText: true,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},
                              child: const Text('Forgot Password?'),
                            ),
                          ),
                          AppButton(
                            text: 'Log In',
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                provider.login();
                              }
                            },
                          ),
                          const SizedBox(height: 16),
                          AgreementSection(),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Don’t have an account yet?',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                              TextButton(
                                onPressed: () {
                                  Get.to(() => const RegisterScreen1());
                                },
                                child: const Text('Sign Up'),
                              )
                            ],
                          ),
                          const SizedBox(height: 16),
                          // Google & Facebook buttons ...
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
