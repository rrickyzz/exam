import 'dart:convert';

import 'package:exam/features/auth/data/datasources/auth_remote_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:http/http.dart' as http;

import 'package:exam/features/auth/data/datasources/auth_remote.dart';
import 'package:exam/features/auth/data/models/user.dart';
import 'package:exam/core/error/exceptions.dart';

// -------------------- MOCK --------------------

class MockHttpClient extends Mock implements http.Client {}

void main() {
  late AuthRemoteDataSourceImpl datasource;
  late MockHttpClient mockClient;

  const baseUrl = 'https://reqres.in';

  setUp(() {
    mockClient = MockHttpClient();

    datasource = AuthRemoteDataSourceImpl(
      client: mockClient,
      baseUrl: baseUrl,
    );
  });

  // =========================================================
  // LOGIN API TESTS
  // =========================================================
  group('Login API Service', () {
    const email = 'test@example.com';
    const password = 'password123';

    test('returns UserModel when login is successful (200)', () async {
      when(() => mockClient.post(
            Uri.parse('$baseUrl/api/login'),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
          )).thenAnswer(
        (_) async => http.Response(
          jsonEncode({
            'id': 1,
            'token': 'abc123',
          }),
          200,
        ),
      );

      final result = await datasource.login(email, password);

      expect(result, isA<UserModel>());
      expect(result.token, 'abc123');
    });

    test('throws UnauthorizedException on 401', () async {
      when(() => mockClient.post(
            Uri.parse('$baseUrl/api/login'),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
          )).thenAnswer(
        (_) async => http.Response(
          jsonEncode({'error': 'Invalid credentials'}),
          401,
        ),
      );

      expect(
        () => datasource.login(email, password),
        throwsA(isA<UnauthorizedException>()),
      );
    });

    test('throws ServerException on 500', () async {
      when(() => mockClient.post(
            Uri.parse('$baseUrl/api/login'),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
          )).thenAnswer(
        (_) async => http.Response(
          'Server error',
          500,
        ),
      );

      expect(
        () => datasource.login(email, password),
        throwsA(isA<InternalServerErrorException>()),
      );
    });
  });

  // =========================================================
  // REGISTER API TESTS
  // =========================================================
  group('Register API Service', () {
    const email = 'newuser@example.com';
    const password = 'password123';

    test('returns UserModel when register is successful (201)', () async {
      when(() => mockClient.post(
            Uri.parse('$baseUrl/api/register'),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
          )).thenAnswer(
        (_) async => http.Response(
          jsonEncode({
            'id': 2,
            'token': 'registertoken',
          }),
          201,
        ),
      );

      final result = await datasource.register(email, password);

      expect(result, isA<UserModel>());
      expect(result.token, 'registertoken');
    });

    test('throws BadRequestException on 400', () async {
      when(() => mockClient.post(
            Uri.parse('$baseUrl/api/register'),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
          )).thenAnswer(
        (_) async => http.Response(
          jsonEncode({'error': 'Email already taken'}),
          400,
        ),
      );

      expect(
        () => datasource.register(email, password),
        throwsA(isA<BadRequestException>()),
      );
    });
  });
}
