import '../entities/reparation.dart';
import '../repositories/reparation_repository.dart';

class CreateReparation {
  const CreateReparation(this.repository);

  final ReparationRepository repository;

  Future<Reparation> call(Reparation reparation) =>
      repository.create(reparation);
}
