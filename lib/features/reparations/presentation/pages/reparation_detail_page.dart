import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/number_formatter.dart';
import '../../../../shared/widgets/detail_page_widgets.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../dashboard/presentation/dashboard_provider.dart';
import '../providers/reparation_providers.dart';
import '../providers/reparation_reference_providers.dart';
import '../widgets/reparation_card.dart';
import 'reparation_form_dialog.dart';

class ReparationDetailPage extends ConsumerWidget {
  const ReparationDetailPage({super.key, required this.reparationId});
  final int reparationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(reparationsProvider);
    final vehicles = ref.watch(reparationVehiculesProvider).value ?? [];
    final mechanics = ref.watch(reparationMecaniciensProvider).value ?? [];
    return state.when(
      loading: () => const LoadingWidget(),
      error: (error, _) => Center(child: Text(error.toString())),
      data: (values) {
        final item = values.where((e) => e.id == reparationId).firstOrNull;
        if (item == null) {
          return const Center(child: Text('Réparation introuvable'));
        }
        final vehicle = vehicles
            .where((e) => e.id == item.vehiculeId)
            .firstOrNull;
        final mechanic = mechanics
            .where((e) => e.id == item.mecanicienId)
            .firstOrNull;
        Future<void> edit() async {
          final saved = await showDialog<bool>(
            context: context,
            builder: (_) => ReparationFormDialog(reparation: item),
          );
          if (saved == true) {
            ref.invalidate(reparationsProvider);
            ref.invalidate(dashboardProvider);
          }
        }

        Future<void> remove() async {
          if (!await confirmDelete(
                context,
                'Supprimer cette réparation ?',
                item.description,
              ) ||
              !context.mounted) {
            return;
          }
          await ref.read(deleteReparationProvider).call(reparationId);
          ref.invalidate(reparationsProvider);
          ref.invalidate(dashboardProvider);
          if (context.mounted) context.go('/reparations');
        }

        return SafeArea(
          child: Column(
            children: [
              DetailPageHeader(
                title: 'Réparation #$reparationId',
                subtitle: item.statut.label,
                fallbackPath: '/reparations',
                onEdit: edit,
                onDelete: remove,
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  children: [
                    DetailSection(
                      title: 'Intervention',
                      child: InformationCard(
                        values: {
                          'Description': item.description,
                          'Date': formatDate(item.dateReparation),
                          'Statut': item.statut.label,
                          'Coût': '${formatNumber(item.cout)} GNF',
                        },
                      ),
                    ),
                    const SizedBox(height: 26),
                    DetailSection(
                      title: 'Affectation',
                      child: InformationCard(
                        values: {
                          'Véhicule': vehicle == null
                              ? 'Véhicule inconnu'
                              : '${vehicle.immatriculation} • ${vehicle.nomComplet}',
                          'Mécanicien':
                              mechanic?.nomComplet ?? 'Mécanicien inconnu',
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
