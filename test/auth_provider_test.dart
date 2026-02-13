import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:exam/features/auth/domain/entities/user.dart';
import 'package:exam/features/auth/domain/usecases/login.dart';
import 'package:exam/features/auth/domain/usecases/register.dart';
import 'package:exam/features/auth/presentation/providers/auth_provider.dart';
import 'package:exam/core/error/failure.dart';

// -------------------- MOCKS --------------------

class MockLoginUseCase extends Mock implements LoginUseCase {}

class MockRegisterUseCase extends Mock implements RegisterUseCase {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AuthProvider provider;
  late MockLoginUseCase mockLogin;
  late MockRegisterUseCase mockRegister;

  const testEmail = 'test@example.com';
  const testPassword = 'Password123!';
  final fakeUser = User(id: 1, token: 'testtoken');

  setUp(() {
    mockLogin = MockLoginUseCase();
    mockRegister = MockRegisterUseCase();

    provider = AuthProvider(
      loginUseCase: mockLogin,
      registerUseCase: mockRegister,
    );

    // Set initial controller values (important!)
    provider.emailController.text = testEmail;
    provider.passwordController.text = testPassword;
  });

  // =========================================================
  // FORM VALIDATION TESTS
  // =========================================================
  group('Form Validation', () {
    test('Empty email returns error', () {
      expect(provider.validateEmail(''), 'Email is required');
    });

    test('Invalid email returns error', () {
      expect(
        provider.validateEmail('invalidemail'),
        'Ensure that you’re entering the correct email',
      );
    });

    test('Valid email returns null', () {
      expect(provider.validateEmail(testEmail), null);
    });

    test('Empty password returns error', () {
      expect(provider.validatePassword(''), 'Password is required');
    });

    test('Valid password returns null', () {
      expect(provider.validatePassword(testPassword), null);
    });
  });

  // =========================================================
  // LOGIN STATE MANAGEMENT TESTS
  // =========================================================
  group('Login State Management', () {
    test('Sets isLoading true during login and false after success', () async {
      when(() => mockLogin.call(testEmail, testPassword))
          .thenAnswer((_) async => fakeUser);

      final future = provider.login();

      expect(provider.isLoading, true);

      await future;

      expect(provider.isLoading, false);
      expect(provider.errorMessage, null);
    });

    test('Sets errorMessage when login throws Failure', () async {
      when(() => mockLogin.call(testEmail, testPassword))
          .thenThrow(Failure('Login failed'));

      await provider.login();

      expect(provider.isLoading, false);
      expect(provider.errorMessage, 'Login failed');
    });

    test('Sets generic errorMessage on unknown exception', () async {
      when(() => mockLogin.call(testEmail, testPassword))
          .thenThrow(Exception('Something broke'));

      await provider.login();

      expect(provider.isLoading, false);
      expect(provider.errorMessage, 'Unexpected error occurred');
    });
  });

  // =========================================================
  // PASSWORD CHECKLIST TESTS
  // =========================================================
  group('Password Checklist', () {
    test('Strong password updates checklist correctly', () {
      provider.passwordController.text = 'Password1!';

      provider.validatePassword(provider.passwordController.text);

      expect(provider.hasMinLength, true);
      expect(provider.hasUppercase, true);
      expect(provider.hasAlphanumeric, true);
      expect(provider.hasSpecialChar, true);
    });

    test('Weak password updates checklist correctly', () {
      provider.passwordController.text = 'pass';

      provider.validatePassword(provider.passwordController.text);

      expect(provider.hasMinLength, false);
      expect(provider.hasUppercase, false);
      expect(provider.hasAlphanumeric, false);
      expect(provider.hasSpecialChar, false);
    });
  });

  // =========================================================
// REGISTER STATE MANAGEMENT TESTS
// =========================================================
  group('Register State Management', () {
    const registerEmail = 'newuser@example.com';
    const registerPassword = 'Password123!';
    final fakeRegisteredUser = User(id: 2, token: 'registertoken');

    setUp(() {
      provider.emailController.text = registerEmail;
      provider.passwordController.text = registerPassword;
    });

    test('Sets isLoading true during register and false after success',
        () async {
      when(() => mockRegister.call(registerEmail, registerPassword))
          .thenAnswer((_) async => fakeRegisteredUser);

      final future = provider.register();

      expect(provider.isLoading, true);

      await future;

      expect(provider.isLoading, false);
      expect(provider.errorMessage, null);
    });

    test('Sets errorMessage when register throws Failure', () async {
      when(() => mockRegister.call(registerEmail, registerPassword))
          .thenThrow(Failure('Register failed'));

      await provider.register();

      expect(provider.isLoading, false);
      expect(provider.errorMessage, 'Register failed');
    });

    test('Sets generic errorMessage on unknown register exception', () async {
      when(() => mockRegister.call(registerEmail, registerPassword))
          .thenThrow(Exception('Something broke'));

      await provider.register();

      expect(provider.isLoading, false);
      expect(provider.errorMessage, 'Unexpected error occurred');
    });
  });
}
