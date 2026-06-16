import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/presentation/page_header.dart';
import '../../../dashboard/presentation/dashboard_provider.dart';
import '../../domain/entities/reparation.dart';
import '../../domain/entities/reparation_references.dart';
import '../providers/reparation_providers.dart';
import '../providers/reparation_reference_providers.dart';
import '../widgets/reparation_card.dart';
import 'reparation_form_dialog.dart';

class ReparationListPage extends ConsumerStatefulWidget {
  const ReparationListPage({super.key});

  @override
  ConsumerState<ReparationListPage> createState() => _ReparationListPageState();
}

class _ReparationListPageState extends ConsumerState<ReparationListPage> {
  String search = '';

  void refresh() {
    ref.invalidate(reparationsProvider);
    ref.invalidate(dashboardProvider);
  }

  T? byId<T>(List<T> values, int id, int? Function(T) getId) {
    for (final value in values) {
      if (getId(value) == id) return value;
    }
    return null;
  }

  Future<void> openForm([Reparation? reparation]) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => ReparationFormDialog(reparation: reparation),
    );
    if (saved == true) refresh();
  }

  Future<void> delete(Reparation reparation) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer cette réparation ?'),
        content: Text(reparation.description),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (confirmed != true || reparation.id == null) return;
    try {
      await ref.read(deleteReparationProvider).call(reparation.id!);
      refresh();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final repairsState = ref.watch(reparationsProvider);
    final vehiclesState = ref.watch(reparationVehiculesProvider);
    final mechanicsState = ref.watch(reparationMecaniciensProvider);
    return SafeArea(
      child: Column(
        children: [
          PageHeader(
            title: 'Réparations',
            subtitle: 'Planifiez et suivez les réparations de l’atelier',
            action: FilledButton.icon(
              onPressed: openForm,
              icon: const Icon(Icons.add_task),
              label: const Text('Nouvelle réparation'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 14),
            child: TextField(
              onChanged: (value) =>
                  setState(() => search = value.toLowerCase()),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Rechercher une réparation...',
                suffixIcon: IconButton(
                  tooltip: 'Actualiser',
                  onPressed: refresh,
                  icon: const Icon(Icons.refresh),
                ),
              ),
            ),
          ),
          Expanded(
            child: repairsState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text(error.toString())),
              data: (repairs) => vehiclesState.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(child: Text(error.toString())),
                data: (vehicles) => mechanicsState.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, _) => Center(child: Text(error.toString())),
                  data: (mechanics) {
                    final visible = repairs.where((repair) {
                      final vehicle = byId<VehiculeReference>(
                        vehicles,
                        repair.vehiculeId,
                        (value) => value.id,
                      );
                      final mechanic = byId<MecanicienReference>(
                        mechanics,
                        repair.mecanicienId,
                        (value) => value.id,
                      );
                      return '${repair.description} ${repair.statut.label} ${vehicle?.immatriculation ?? ''} ${mechanic?.nomComplet ?? ''}'
                          .toLowerCase()
                          .contains(search);
                    }).toList();
                    return ListView.separated(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                      itemCount: visible.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final repair = visible[index];
                        final vehicle = byId<VehiculeReference>(
                          vehicles,
                          repair.vehiculeId,
                          (value) => value.id,
                        );
                        final mechanic = byId<MecanicienReference>(
                          mechanics,
                          repair.mecanicienId,
                          (value) => value.id,
                        );
                        return ReparationCard(
                          reparation: repair,
                          vehicule: vehicle,
                          mecanicien: mechanic,
                          onOpen: () =>
                              context.push('/reparations/${repair.id}'),
                          onEdit: () => openForm(repair),
                          onDelete: () => delete(repair),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
