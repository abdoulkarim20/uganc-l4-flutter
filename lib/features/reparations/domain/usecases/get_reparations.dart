import '../entities/reparation.dart';
import '../repositories/reparation_repository.dart';

class GetReparations {
  const GetReparations(this.repository);

  final ReparationRepository repository;

  Future<List<Reparation>> call() => repository.getAll();
}
