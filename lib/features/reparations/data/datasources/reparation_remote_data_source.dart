import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/api_client.dart';
import '../models/reparation_model.dart';

class ReparationRemoteDataSource {
  const ReparationRemoteDataSource(this.apiClient);
  final ApiClient apiClient;

  Future<List<ReparationModel>> getReparations() async {
    final data = await apiClient.get(AppConstants.reparationsPath);
    if (data is List) {
      return data
          .map(
            (json) => ReparationModel.fromJson(Map<String, dynamic>.from(json)),
          )
          .toList();
    }
    if (data is Map) {
      return [ReparationModel.fromJson(Map<String, dynamic>.from(data))];
    }
    return [];
  }

  Future<ReparationModel> createReparation(ReparationModel reparation) async {
    final data = await apiClient.post(
      AppConstants.reparationsPath,
      data: reparation.toJson(),
    );
    return ReparationModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<ReparationModel> updateReparation(ReparationModel reparation) async {
    final data = await apiClient.put(
      '${AppConstants.reparationsPath}/${reparation.id}',
      data: reparation.toJson(),
    );
    return ReparationModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<void> deleteReparation(int id) =>
      apiClient.delete('${AppConstants.reparationsPath}/$id');
}
