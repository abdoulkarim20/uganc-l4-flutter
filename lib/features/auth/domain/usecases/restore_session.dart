import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

class RestoreSession {
  const RestoreSession(this.repository);
  final AuthRepository repository;

  Future<AuthUser?> call() async {
    if (!await repository.hasToken()) return null;
    try {
      return await repository.getCurrentUser();
    } catch (_) {
      await repository.logout();
      return null;
    }
  }
}
