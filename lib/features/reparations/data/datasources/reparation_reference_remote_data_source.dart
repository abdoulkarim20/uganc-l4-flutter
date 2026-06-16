import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/reparation_references.dart';

class ReparationReferenceRemoteDataSource {
  const ReparationReferenceRemoteDataSource(this.apiClient);
  final ApiClient apiClient;

  Future<List<VehiculeReference>> getVehicules() async {
    final data = await apiClient.get(AppConstants.vehiculesPath);
    if (data is! List) return [];
    return data.map((value) {
      final json = Map<String, dynamic>.from(value);
      return VehiculeReference(
        id: (json['id'] as num).toInt(),
        immatriculation: json['immatriculation'] as String? ?? '',
        marque: json['marque'] as String? ?? '',
        modele: json['modele'] as String? ?? '',
      );
    }).toList();
  }

  Future<List<MecanicienReference>> getMecaniciens() async {
    final data = await apiClient.get(AppConstants.mecaniciensPath);
    if (data is! List) return [];
    return data.map((value) {
      final json = Map<String, dynamic>.from(value);
      return MecanicienReference(
        id: (json['id'] as num).toInt(),
        nom: json['nom'] as String? ?? '',
        prenom: json['prenom'] as String? ?? '',
      );
    }).toList();
  }
}
