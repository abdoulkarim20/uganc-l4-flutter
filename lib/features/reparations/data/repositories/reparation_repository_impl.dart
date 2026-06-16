import '../../domain/entities/reparation.dart';
import '../../domain/repositories/reparation_repository.dart';
import '../datasources/reparation_remote_data_source.dart';
import '../models/reparation_model.dart';

class ReparationRepositoryImpl implements ReparationRepository {
  const ReparationRepositoryImpl(this.remoteDataSource);

  final ReparationRemoteDataSource remoteDataSource;

  @override
  Future<List<Reparation>> getAll() => remoteDataSource.getReparations();

  @override
  Future<Reparation> create(Reparation reparation) {
    return remoteDataSource.createReparation(
      ReparationModel.fromEntity(reparation),
    );
  }

  @override
  Future<Reparation> update(Reparation reparation) {
    return remoteDataSource.updateReparation(
      ReparationModel.fromEntity(reparation),
    );
  }

  @override
  Future<void> delete(int id) => remoteDataSource.deleteReparation(id);
}
