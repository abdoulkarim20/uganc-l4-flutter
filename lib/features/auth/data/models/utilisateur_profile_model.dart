import '../../domain/entities/utilisateur_profile.dart';

class UtilisateurProfileModel extends UtilisateurProfile {
  const UtilisateurProfileModel({
    required super.id,
    required super.nom,
    required super.prenom,
    required super.telephone,
    required super.username,
    required super.role,
  });

  factory UtilisateurProfileModel.fromJson(Map<String, dynamic> json) {
    return UtilisateurProfileModel(
      id: (json['id'] as num?)?.toInt(),
      nom: json['nom'] as String? ?? '',
      prenom: json['prenom'] as String? ?? '',
      telephone: json['telephone'] as String? ?? '',
      username: json['username'] as String? ?? '',
      role: json['role']?.toString() ?? '',
    );
  }
}
