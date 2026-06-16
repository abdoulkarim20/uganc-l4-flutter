import '../../domain/entities/auth_user.dart';

class AuthResponseModel {
  const AuthResponseModel({
    required this.accessToken,
    required this.tokenType,
    required this.expiresIn,
    required this.username,
    required this.roles,
  });

  final String accessToken;
  final String tokenType;
  final int expiresIn;
  final String username;
  final List<String> roles;

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      accessToken: json['accessToken'] as String? ?? '',
      tokenType: json['tokenType'] as String? ?? 'Bearer',
      expiresIn: json['expiresIn'] as int? ?? 0,
      username: json['username'] as String? ?? '',
      roles: List<String>.from(json['roles'] as List? ?? const []),
    );
  }

  AuthUser toEntity() => AuthUser(username: username, roles: roles);
}
