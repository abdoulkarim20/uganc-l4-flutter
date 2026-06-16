import '../repositories/reparation_repository.dart';

class DeleteReparation {
  const DeleteReparation(this.repository);

  final ReparationRepository repository;

  Future<void> call(int id) => repository.delete(id);
}
