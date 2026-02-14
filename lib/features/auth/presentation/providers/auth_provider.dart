import 'package:exam/core/error/failure.dart';
import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/features/home/presentation/screens/index.dart';
import 'package:flutter/material.dart';
import 'package:exam/features/auth/domain/usecases/login.dart';
import 'package:exam/features/auth/domain/usecases/register.dart';
import 'package:get/get.dart';

class AuthProvider extends ChangeNotifier {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;

  AuthProvider({
    required this.loginUseCase,
    required this.registerUseCase,
  }) {
    passwordController.addListener(_validatePassword);
  }

  // Password validation
  bool hasMinLength = false;
  bool hasUppercase = false;
  bool hasAlphanumeric = false;
  bool hasSpecialChar = false;

  // UI state
  bool isLoading = false;
  String? errorMessage;

  clearError() {
    errorMessage = null;
    notifyListeners();
  }

  clearControllers() {
    emailController.clear();
    passwordController.clear();
    notifyListeners();
  }

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Validation
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value)) {
      return 'Ensure that you’re entering the correct email';
    }

    return null;
  }

  void _validatePassword() {
    final password = passwordController.text;

    hasMinLength = password.length >= 8;
    hasUppercase = password.contains(RegExp(r'[A-Z]'));
    hasAlphanumeric = password.contains(RegExp(r'[0-9a-zA-Z]')) &&
        password.contains(RegExp(r'[0-9]'));
    hasSpecialChar = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    notifyListeners();
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return "Password is required";
    return null;
  }

// ----------------- LOGIN -----------------
  Future<void> login() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await loginUseCase(
        emailController.text,
        passwordController.text,
      );
      clearControllers();
      Get.offAll(() => const DashboardScreen());
    } on Failure catch (f) {
      errorMessage = f.message;
    } catch (e) {
      errorMessage = 'Unexpected error occurred';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

// ----------------- REGISTER -----------------
  Future<void> register() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await registerUseCase(
        emailController.text,
        passwordController.text,
      );
      clearControllers();
      Get.offAll(() => const DashboardScreen());
    } on Failure catch (f) {
      errorMessage = f.message;
    } catch (e) {
      errorMessage = 'Unexpected error occurred';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
