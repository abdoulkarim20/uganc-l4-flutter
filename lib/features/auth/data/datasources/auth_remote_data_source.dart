import '../../../../core/constants/app_constants.dart';
import '../../../../core/exceptions/app_exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/auth_response_model.dart';
import '../models/me_response_model.dart';
import '../models/utilisateur_profile_model.dart';

class AuthRemoteDataSource {
  const AuthRemoteDataSource(this.apiClient);
  final ApiClient apiClient;

  Future<AuthResponseModel> login(String username, String password) async {
    try {
      final data = await apiClient.post(
        '${AppConstants.authPath}/login',
        data: {'username': username, 'password': password},
      );
      return AuthResponseModel.fromJson(Map<String, dynamic>.from(data));
    } on UnauthorizedException {
      throw const UnauthorizedException(
        'Nom d’utilisateur ou mot de passe incorrect.',
      );
    }
  }

  Future<MeResponseModel> me() async {
    final data = await apiClient.get('${AppConstants.authPath}/me');
    return MeResponseModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<UtilisateurProfileModel> getProfile(String username) async {
    final data = await apiClient.get(
      '${AppConstants.utilisateursProfilePath}/${Uri.encodeComponent(username)}',
    );
    return UtilisateurProfileModel.fromJson(Map<String, dynamic>.from(data));
  }
}
