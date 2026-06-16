import '../entities/auth_user.dart';
import '../entities/utilisateur_profile.dart';

abstract class AuthRepository {
  Future<AuthUser> login(String username, String password);
  Future<AuthUser> getCurrentUser();
  Future<UtilisateurProfile> getProfile(String username);
  Future<bool> hasToken();
  Future<void> logout();
}
