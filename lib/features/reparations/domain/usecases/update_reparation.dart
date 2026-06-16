import '../entities/reparation.dart';
import '../repositories/reparation_repository.dart';

class UpdateReparation {
  const UpdateReparation(this.repository);

  final ReparationRepository repository;

  Future<Reparation> call(Reparation reparation) =>
      repository.update(reparation);
}
