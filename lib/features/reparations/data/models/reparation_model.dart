import '../../domain/entities/reparation.dart';

class ReparationModel extends Reparation {
  const ReparationModel({
    super.id,
    required super.dateReparation,
    required super.description,
    required super.cout,
    required super.statut,
    required super.vehiculeId,
    required super.mecanicienId,
  });

  factory ReparationModel.fromJson(Map<String, dynamic> json) {
    return ReparationModel(
      id: json['id'] as int?,
      dateReparation:
          DateTime.tryParse(json['dateReparation'] as String? ?? '') ??
          DateTime.now(),
      description: json['description'] as String? ?? '',
      cout: (json['cout'] as num?)?.toDouble() ?? 0,
      statut: StatutReparation.fromApi(json['statut'] as String?),
      vehiculeId: json['vehiculeId'] as int? ?? 0,
      mecanicienId: json['mecanicienId'] as int? ?? 0,
    );
  }

  factory ReparationModel.fromEntity(Reparation reparation) {
    return ReparationModel(
      id: reparation.id,
      dateReparation: reparation.dateReparation,
      description: reparation.description,
      cout: reparation.cout,
      statut: reparation.statut,
      vehiculeId: reparation.vehiculeId,
      mecanicienId: reparation.mecanicienId,
    );
  }

  Map<String, dynamic> toJson() => {
    if (id != null) 'id': id,
    'dateReparation': _dateToApi(dateReparation),
    'description': description,
    'cout': cout,
    'statut': statut.apiValue,
    'vehiculeId': vehiculeId,
    'mecanicienId': mecanicienId,
  };

  static String _dateToApi(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }
}
