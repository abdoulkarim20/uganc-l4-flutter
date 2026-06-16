import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

class Login {
  const Login(this.repository);
  final AuthRepository repository;

  Future<AuthUser> call(String username, String password) {
    return repository.login(username, password);
  }
}
