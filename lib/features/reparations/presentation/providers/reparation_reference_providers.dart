import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client_provider.dart';
import '../../data/datasources/reparation_reference_remote_data_source.dart';
import '../../domain/entities/reparation_references.dart';

final reparationReferenceRemoteDataSourceProvider =
    Provider<ReparationReferenceRemoteDataSource>(
      (ref) =>
          ReparationReferenceRemoteDataSource(ref.watch(apiClientProvider)),
    );

final reparationVehiculesProvider = FutureProvider<List<VehiculeReference>>(
  (ref) =>
      ref.watch(reparationReferenceRemoteDataSourceProvider).getVehicules(),
);

final reparationMecaniciensProvider = FutureProvider<List<MecanicienReference>>(
  (ref) =>
      ref.watch(reparationReferenceRemoteDataSourceProvider).getMecaniciens(),
);
