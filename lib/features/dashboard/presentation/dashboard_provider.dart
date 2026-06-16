import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../reparations/presentation/providers/reparation_providers.dart';
import '../../reparations/presentation/providers/reparation_reference_providers.dart';
import '../domain/dashboard_data.dart';

final dashboardProvider = FutureProvider<DashboardData>((ref) async {
  return DashboardData(
    mecaniciens: await ref.watch(reparationMecaniciensProvider.future),
    vehicules: await ref.watch(reparationVehiculesProvider.future),
    reparations: await ref.watch(reparationsProvider.future),
  );
});
