import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client_provider.dart';
import '../../data/datasources/reparation_remote_data_source.dart';
import '../../data/repositories/reparation_repository_impl.dart';
import '../../domain/entities/reparation.dart';
import '../../domain/repositories/reparation_repository.dart';
import '../../domain/usecases/create_reparation.dart';
import '../../domain/usecases/delete_reparation.dart';
import '../../domain/usecases/get_reparations.dart';
import '../../domain/usecases/update_reparation.dart';

final reparationRemoteDataSourceProvider = Provider<ReparationRemoteDataSource>(
  (ref) => ReparationRemoteDataSource(ref.watch(apiClientProvider)),
);
final reparationRepositoryProvider = Provider<ReparationRepository>(
  (ref) =>
      ReparationRepositoryImpl(ref.watch(reparationRemoteDataSourceProvider)),
);
final getReparationsProvider = Provider<GetReparations>(
  (ref) => GetReparations(ref.watch(reparationRepositoryProvider)),
);
final createReparationProvider = Provider<CreateReparation>(
  (ref) => CreateReparation(ref.watch(reparationRepositoryProvider)),
);
final updateReparationProvider = Provider<UpdateReparation>(
  (ref) => UpdateReparation(ref.watch(reparationRepositoryProvider)),
);
final deleteReparationProvider = Provider<DeleteReparation>(
  (ref) => DeleteReparation(ref.watch(reparationRepositoryProvider)),
);
final reparationsProvider = FutureProvider<List<Reparation>>(
  (ref) => ref.watch(getReparationsProvider).call(),
);
