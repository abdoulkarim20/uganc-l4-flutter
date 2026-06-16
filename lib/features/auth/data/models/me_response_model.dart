import '../../domain/entities/auth_user.dart';

class MeResponseModel {
  const MeResponseModel({required this.username, required this.roles});

  final String username;
  final List<String> roles;

  factory MeResponseModel.fromJson(Map<String, dynamic> json) {
    return MeResponseModel(
      username: json['username'] as String? ?? '',
      roles: List<String>.from(json['roles'] as List? ?? const []),
    );
  }

  AuthUser toEntity() => AuthUser(username: username, roles: roles);
}
