import '../entities/reparation.dart';

abstract class ReparationRepository {
  Future<List<Reparation>> getAll();
  Future<Reparation> create(Reparation reparation);
  Future<Reparation> update(Reparation reparation);
  Future<void> delete(int id);
}
