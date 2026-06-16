import '../../reparations/domain/entities/reparation.dart';
import '../../reparations/domain/entities/reparation_references.dart';

class DashboardData {
  const DashboardData({
    required this.mecaniciens,
    required this.vehicules,
    required this.reparations,
  });

  final List<MecanicienReference> mecaniciens;
  final List<VehiculeReference> vehicules;
  final List<Reparation> reparations;
}
