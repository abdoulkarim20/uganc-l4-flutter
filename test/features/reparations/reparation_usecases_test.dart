import 'package:flutter_test/flutter_test.dart';
import 'package:karim/features/reparations/domain/entities/reparation.dart';
import 'package:karim/features/reparations/domain/repositories/reparation_repository.dart';
import 'package:karim/features/reparations/domain/usecases/create_reparation.dart';
import 'package:karim/features/reparations/domain/usecases/get_reparations.dart';

void main() {
  test('GetReparations delegates to repository', () async {
    final repairs = await GetReparations(FakeReparationRepository()).call();
    expect(repairs.single.statut, StatutReparation.planifiee);
  });

  test('CreateReparation delegates to repository', () async {
    final repository = FakeReparationRepository();
    final repair = sampleRepair();

    final created = await CreateReparation(repository).call(repair);

    expect(created.id, 2);
    expect(repository.createdReparation, repair);
  });
}

Reparation sampleRepair() => Reparation(
  dateReparation: DateTime(2026, 6, 15),
  description: 'Diagnostic',
  cout: 2000,
  statut: StatutReparation.planifiee,
  vehiculeId: 1,
  mecanicienId: 1,
);

class FakeReparationRepository implements ReparationRepository {
  Reparation? createdReparation;

  @override
  Future<List<Reparation>> getAll() async => [sampleRepair()];

  @override
  Future<Reparation> create(Reparation reparation) async {
    createdReparation = reparation;
    return Reparation(
      id: 2,
      dateReparation: reparation.dateReparation,
      description: reparation.description,
      cout: reparation.cout,
      statut: reparation.statut,
      vehiculeId: reparation.vehiculeId,
      mecanicienId: reparation.mecanicienId,
    );
  }

  @override
  Future<void> delete(int id) async {}

  @override
  Future<Reparation> update(Reparation reparation) async => reparation;
}
