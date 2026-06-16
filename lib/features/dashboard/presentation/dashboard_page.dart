import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/number_formatter.dart';
import '../../../shared/presentation/page_header.dart';
import '../../reparations/domain/entities/reparation.dart';
import '../../reparations/domain/entities/reparation_references.dart';
import '../../reparations/presentation/pages/reparation_form_dialog.dart';
import '../../reparations/presentation/providers/reparation_providers.dart';
import '../domain/dashboard_data.dart';
import 'dashboard_provider.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  Future<void> planRepair(BuildContext context, WidgetRef ref) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => const ReparationFormDialog(),
    );
    if (saved == true) {
      ref.invalidate(reparationsProvider);
      ref.invalidate(dashboardProvider);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardProvider);
    return SafeArea(
      child: Column(
        children: [
          PageHeader(
            title: 'Tableau de bord',
            subtitle: formatDate(DateTime.now()),
            action: FilledButton.icon(
              onPressed: () => planRepair(context, ref),
              icon: const Icon(Icons.add_task),
              label: const Text('Nouvelle réparation'),
            ),
          ),
          Expanded(
            child: state.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text(error.toString())),
              data: (data) => _DashboardContent(data: data),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({required this.data});
  final DashboardData data;

  T? byId<T>(List<T> values, int id, int Function(T) getId) {
    for (final value in values) {
      if (getId(value) == id) return value;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final repairs = [...data.reparations]
      ..sort((a, b) => b.dateReparation.compareTo(a.dateReparation));
    final planned = repairs
        .where((repair) => repair.statut == StatutReparation.planifiee)
        .length;
    final inProgress = repairs
        .where((repair) => repair.statut == StatutReparation.enCours)
        .length;
    final finished = repairs
        .where((repair) => repair.statut == StatutReparation.terminee)
        .length;
    final revenue = repairs.fold<double>(0, (sum, repair) => sum + repair.cout);

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 0, 18, 28),
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 900 ? 3 : 1;
            final width =
                (constraints.maxWidth - ((columns - 1) * 16)) / columns;
            return Wrap(
              spacing: 16,
              runSpacing: 14,
              children: [
                _MetricCard(
                  width: width,
                  title: 'Réparations en cours',
                  value: '${planned + inProgress}',
                  icon: Icons.build_outlined,
                ),
                _MetricCard(
                  width: width,
                  title: 'Réparations terminées',
                  value: '$finished',
                  icon: Icons.task_alt_outlined,
                ),
                _MetricCard(
                  width: width,
                  title: 'Chiffre réalisé',
                  value: '${formatNumber(revenue)} GNF',
                  icon: Icons.payments_outlined,
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 18),
        _StatusCard(
          planned: planned,
          inProgress: inProgress,
          finished: finished,
        ),
        const SizedBox(height: 18),
        _RecentRepairs(
          repairs: repairs.take(6).toList(),
          vehicleFor: (repair) =>
              byId(data.vehicules, repair.vehiculeId, (vehicle) => vehicle.id),
          mechanicFor: (repair) => byId(
            data.mecaniciens,
            repair.mecanicienId,
            (mechanic) => mechanic.id,
          ),
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.width,
    required this.title,
    required this.value,
    required this.icon,
  });
  final double width;
  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    height: 148,
    child: Card(
      child: InkWell(
        onTap: () => context.go('/reparations'),
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  Icon(icon, color: AppTheme.primary),
                ],
              ),
              const Spacer(),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    required this.planned,
    required this.inProgress,
    required this.finished,
  });
  final int planned;
  final int inProgress;
  final int finished;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'État des réparations',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _StatusItem(label: 'Planifiées', value: planned),
              _StatusItem(label: 'En cours', value: inProgress),
              _StatusItem(label: 'Terminées', value: finished),
            ],
          ),
        ],
      ),
    ),
  );
}

class _StatusItem extends StatelessWidget {
  const _StatusItem({required this.label, required this.value});
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        CircleAvatar(
          backgroundColor: AppTheme.background,
          foregroundColor: AppTheme.primary,
          child: Text(
            '$value',
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, textAlign: TextAlign.center),
      ],
    ),
  );
}

class _RecentRepairs extends StatelessWidget {
  const _RecentRepairs({
    required this.repairs,
    required this.vehicleFor,
    required this.mechanicFor,
  });
  final List<Reparation> repairs;
  final VehiculeReference? Function(Reparation) vehicleFor;
  final MecanicienReference? Function(Reparation) mechanicFor;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Interventions récentes',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              TextButton(
                onPressed: () => context.go('/reparations'),
                child: const Text('Tout voir'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (repairs.isEmpty)
            const Text('Aucune intervention récente')
          else
            for (final repair in repairs)
              ListTile(
                contentPadding: EdgeInsets.zero,
                onTap: () => context.push('/reparations/${repair.id}'),
                leading: const Icon(Icons.build_outlined),
                title: Text(
                  repair.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  '${vehicleFor(repair)?.immatriculation ?? 'Véhicule inconnu'} · '
                  '${mechanicFor(repair)?.nomComplet ?? 'Mécanicien inconnu'}',
                ),
                trailing: Text('${formatNumber(repair.cout)} GNF'),
              ),
        ],
      ),
    ),
  );
}

String formatDate(DateTime date) =>
    '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
