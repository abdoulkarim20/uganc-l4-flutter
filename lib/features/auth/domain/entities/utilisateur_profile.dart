class UtilisateurProfile {
  const UtilisateurProfile({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.telephone,
    required this.username,
    required this.role,
  });

  final int? id;
  final String nom;
  final String prenom;
  final String telephone;
  final String username;
  final String role;

  String get nomComplet => '$prenom $nom'.trim();
}
