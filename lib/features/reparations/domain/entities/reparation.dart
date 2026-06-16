enum StatutReparation {
  planifiee('planifiee', 'Planifiée'),
  enCours('en_cours', 'En cours'),
  terminee('terminee', 'Terminée');

  const StatutReparation(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static StatutReparation fromApi(String? value) {
    return StatutReparation.values.firstWhere(
      (status) => status.apiValue == value,
      orElse: () => StatutReparation.planifiee,
    );
  }
}

class Reparation {
  const Reparation({
    this.id,
    required this.dateReparation,
    required this.description,
    required this.cout,
    required this.statut,
    required this.vehiculeId,
    required this.mecanicienId,
  });

  final int? id;
  final DateTime dateReparation;
  final String description;
  final double cout;
  final StatutReparation statut;
  final int vehiculeId;
  final int mecanicienId;
}
