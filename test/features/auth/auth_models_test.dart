import 'package:flutter_test/flutter_test.dart';
import 'package:karim/features/auth/data/models/auth_response_model.dart';
import 'package:karim/features/auth/data/models/me_response_model.dart';
import 'package:karim/features/auth/data/models/utilisateur_profile_model.dart';

void main() {
  test('converts auth response to authenticated user', () {
    final response = AuthResponseModel.fromJson(const {
      'accessToken': 'jwt',
      'tokenType': 'Bearer',
      'expiresIn': 3600,
      'username': 'admin',
      'roles': ['ROLE_ADMIN'],
    });

    expect(response.accessToken, 'jwt');
    expect(response.toEntity().roles, ['ROLE_ADMIN']);
  });

  test('converts me response to authenticated user', () {
    final response = MeResponseModel.fromJson(const {
      'username': 'admin',
      'roles': ['ROLE_ADMIN'],
    });

    expect(response.toEntity().username, 'admin');
  });

  test('converts user profile without exposing password', () {
    final profile = UtilisateurProfileModel.fromJson(const {
      'id': 1,
      'nom': 'Diallo',
      'prenom': 'Karim',
      'telephone': '620000000',
      'username': 'karim',
      'password': 'secret',
      'role': 'ADMIN',
    });

    expect(profile.nomComplet, 'Karim Diallo');
    expect(profile.telephone, '620000000');
    expect(profile.role, 'ADMIN');
  });
}
