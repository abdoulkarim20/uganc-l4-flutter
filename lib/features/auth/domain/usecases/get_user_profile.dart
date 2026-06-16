import '../entities/utilisateur_profile.dart';
import '../repositories/auth_repository.dart';

class GetUserProfile {
  const GetUserProfile(this.repository);
  final AuthRepository repository;

  Future<UtilisateurProfile> call(String username) =>
      repository.getProfile(username);
}
