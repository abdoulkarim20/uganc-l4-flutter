import 'package:flutter/material.dart';

import '../../../../core/utils/number_formatter.dart';
import '../../../../shared/widgets/garage_entity_card.dart';
import '../../domain/entities/reparation.dart';
import '../../domain/entities/reparation_references.dart';

class ReparationCard extends StatelessWidget {
  const ReparationCard({
    super.key,
    required this.reparation,
    required this.vehicule,
    required this.mecanicien,
    required this.onOpen,
    required this.onEdit,
    required this.onDelete,
  });

  final Reparation reparation;
  final VehiculeReference? vehicule;
  final MecanicienReference? mecanicien;
  final VoidCallback onOpen;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) => GarageEntityCard(
    icon: Icons.build_outlined,
    title: reparation.description,
    subtitle:
        '${vehicule?.immatriculation ?? 'Véhicule inconnu'} · '
        '${mecanicien?.nomComplet ?? 'Mécanicien inconnu'}\n'
        '${formatDate(reparation.dateReparation)} · ${formatNumber(reparation.cout)} GNF',
    badge: _StatusBadge(status: reparation.statut),
    onOpen: onOpen,
    onEdit: onEdit,
    onDelete: onDelete,
  );
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});
  final StatutReparation status;

  @override
  Widget build(BuildContext context) =>
      Chip(label: Text(status.label), visualDensity: VisualDensity.compact);
}

String formatDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day/$month/${date.year}';
}
