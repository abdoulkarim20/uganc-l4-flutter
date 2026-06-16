import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/entities/utilisateur_profile.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this.remoteDataSource, this.tokenStorage);

  final AuthRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;

  @override
  Future<AuthUser> login(String username, String password) async {
    final response = await remoteDataSource.login(username, password);
    await tokenStorage.saveToken(response.accessToken);
    return response.toEntity();
  }

  @override
  Future<AuthUser> getCurrentUser() async {
    return (await remoteDataSource.me()).toEntity();
  }

  @override
  Future<UtilisateurProfile> getProfile(String username) =>
      remoteDataSource.getProfile(username);

  @override
  Future<bool> hasToken() async {
    final token = await tokenStorage.readToken();
    return token != null && token.isNotEmpty;
  }

  @override
  Future<void> logout() => tokenStorage.deleteToken();
}
