import 'package:exam/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:exam/features/auth/data/datasources/auth_remote_impl.dart';
import 'package:exam/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:exam/features/auth/domain/usecases/login.dart';
import 'package:exam/features/auth/domain/usecases/register.dart';
import 'package:exam/features/auth/presentation/providers/auth_provider.dart';
import 'package:exam/features/auth/presentation/screens/login.dart';
import 'package:exam/features/auth/presentation/screens/otp.dart';
import 'package:exam/features/auth/presentation/screens/register1.dart';
import 'package:exam/features/auth/presentation/screens/register2.dart';
import 'package:exam/features/home/presentation/screens/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

import 'core/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    //  Create the low-level dependency: http client
    final client = http.Client();
    FlutterSecureStorage secureStorage = const FlutterSecureStorage();
    //  Create remote data source
    final remoteDataSource =
        AuthRemoteDataSourceImpl(client: client, baseUrl: 'https://reqres.in');
    final localDataSource = AuthLocalDataSourceImpl(
        secureStorage: secureStorage); // Add local data source

    // Create repository implementation
    final repository = AuthRepositoryImpl(remoteDataSource, localDataSource);

    //  Create use cases
    final loginUseCase = LoginUseCase(repository);
    final registerUseCase = RegisterUseCase(repository);

    return ChangeNotifierProvider(
      create: (_) => AuthProvider(
        loginUseCase: loginUseCase,
        registerUseCase: registerUseCase,
      ),
      child: GetMaterialApp(
          initialRoute: '/login',
          title: 'Flutter Demo',
          getPages: [
            GetPage(name: '/login', page: () => const LoginScreen()),
            GetPage(name: '/register1', page: () => const RegisterScreen1()),
            GetPage(name: '/register1', page: () => const RegisterScreen1()),
            GetPage(name: '/register2', page: () => const RegisterScreen2()),
            GetPage(name: '/otp', page: () => const OtpScreen()),
            GetPage(name: '/', page: () => const DashboardScreen()),
          ],
          theme: AppTheme.lightTheme,
          // home: const RegisterScreen1(),
          home: const DashboardScreen()),
    );
  }
}
