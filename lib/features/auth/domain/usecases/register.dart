import 'package:exam/features/auth/domain/entities/user.dart';
import 'package:exam/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;
  RegisterUseCase(this.repository);
  Future<User> call(String email, String password) {
    return repository.register(email, password);
  }
}
