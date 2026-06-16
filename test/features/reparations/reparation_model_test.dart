import 'package:flutter_test/flutter_test.dart';
import 'package:karim/features/reparations/data/models/reparation_model.dart';
import 'package:karim/features/reparations/domain/entities/reparation.dart';

void main() {
  test('converts reparation JSON to typed model and back', () {
    final model = ReparationModel.fromJson(const {
      'id': 1,
      'dateReparation': '2026-06-15',
      'description': 'Diagnostic',
      'cout': 2000,
      'statut': 'en_cours',
      'vehiculeId': 2,
      'mecanicienId': 3,
    });

    expect(model.statut, StatutReparation.enCours);
    expect(model.toJson()['dateReparation'], '2026-06-15');
    expect(model.toJson()['statut'], 'en_cours');
  });
}
