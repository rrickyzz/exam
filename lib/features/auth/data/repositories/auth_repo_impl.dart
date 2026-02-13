import 'package:exam/core/error/exceptions.dart';
import 'package:exam/core/error/failure.dart';
import 'package:exam/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:exam/features/auth/data/datasources/auth_remote.dart';
import 'package:exam/features/auth/domain/entities/user.dart';
import 'package:exam/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource local;

  AuthRepositoryImpl(this.remoteDataSource, this.local);

  @override
  Future<User> login(String email, String password) async {
    try {
      final userModel = await remoteDataSource.login(email, password);
      await saveToken(userModel.token ?? ''); // Save token on successful login
      return userModel; // UserModel → User entity if needed
    } on BadRequestException catch (e) {
      throw AuthFailure(e.message);
    } on UnauthorizedException catch (e) {
      throw AuthFailure(e.message);
    } on InternalServerErrorException catch (e) {
      throw ServerFailure(e.message);
    } on UnknownException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<User> register(String email, String password) async {
    try {
      final userModel = await remoteDataSource.register(email, password);
      await saveToken(
          userModel.token ?? ''); // Save token on successful register
      return userModel;
    } on BadRequestException catch (e) {
      throw AuthFailure(e.message);
    } on UnauthorizedException catch (e) {
      throw AuthFailure(e.message);
    } on InternalServerErrorException catch (e) {
      throw ServerFailure(e.message);
    } on UnknownException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<String?> getToken() async => local.getToken();

  @override
  Future<void> logout() async => local.deleteToken();

  @override
  Future<void> saveToken(String token) async => local.saveToken(token);
}
