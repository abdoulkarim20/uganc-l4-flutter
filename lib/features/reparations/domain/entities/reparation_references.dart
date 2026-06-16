class VehiculeReference {
  const VehiculeReference({
    required this.id,
    required this.immatriculation,
    required this.marque,
    required this.modele,
  });

  final int id;
  final String immatriculation;
  final String marque;
  final String modele;

  String get nomComplet => '$marque $modele'.trim();
}

class MecanicienReference {
  const MecanicienReference({
    required this.id,
    required this.nom,
    required this.prenom,
  });

  final int id;
  final String nom;
  final String prenom;

  String get nomComplet => '$prenom $nom'.trim();
}
