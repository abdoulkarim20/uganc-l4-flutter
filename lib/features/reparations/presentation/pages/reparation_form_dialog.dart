import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/widgets/garage_form_dialog.dart';
import '../../domain/entities/reparation.dart';
import '../providers/reparation_providers.dart';
import '../providers/reparation_reference_providers.dart';
import '../widgets/reparation_card.dart';

class ReparationFormDialog extends ConsumerStatefulWidget {
  const ReparationFormDialog({super.key, this.reparation});

  final Reparation? reparation;

  @override
  ConsumerState<ReparationFormDialog> createState() =>
      _ReparationFormDialogState();
}

class _ReparationFormDialogState extends ConsumerState<ReparationFormDialog> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController descriptionController;
  late final TextEditingController coutController;
  late DateTime date;
  late StatutReparation statut;
  int? vehiculeId;
  int? mecanicienId;
  bool saving = false;

  @override
  void initState() {
    super.initState();
    descriptionController = TextEditingController(
      text: widget.reparation?.description ?? '',
    );
    coutController = TextEditingController(
      text: widget.reparation?.cout.toString() ?? '',
    );
    date = widget.reparation?.dateReparation ?? DateTime.now();
    statut = widget.reparation?.statut ?? StatutReparation.planifiee;
    vehiculeId = widget.reparation?.vehiculeId;
    mecanicienId = widget.reparation?.mecanicienId;
  }

  @override
  void dispose() {
    descriptionController.dispose();
    coutController.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final value = await showDatePicker(
      context: context,
      initialDate: date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (value != null) setState(() => date = value);
  }

  Future<void> save() async {
    if (!formKey.currentState!.validate() ||
        vehiculeId == null ||
        mecanicienId == null) {
      return;
    }
    setState(() => saving = true);
    final reparation = Reparation(
      id: widget.reparation?.id,
      dateReparation: date,
      description: descriptionController.text.trim(),
      cout: double.parse(coutController.text.replaceAll(',', '.')),
      statut: statut,
      vehiculeId: vehiculeId!,
      mecanicienId: mecanicienId!,
    );
    try {
      if (reparation.id == null) {
        await ref.read(createReparationProvider).call(reparation);
      } else {
        await ref.read(updateReparationProvider).call(reparation);
      }
      if (mounted) Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;
      setState(() => saving = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final vehiclesState = ref.watch(reparationVehiculesProvider);
    final mechanicsState = ref.watch(reparationMecaniciensProvider);
    return GarageFormDialog(
      title: widget.reparation == null
          ? 'Nouvelle réparation'
          : 'Modifier la réparation',
      cancelAction: saving ? null : () => Navigator.pop(context),
      content: SizedBox(
        width: 620,
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: descriptionController,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Description'),
                  validator: requiredField,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: coutController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(labelText: 'Coût en GNF'),
                  validator: (value) {
                    if (requiredField(value) != null) return 'Champ requis';
                    if (double.tryParse(value!.replaceAll(',', '.')) == null) {
                      return 'Montant invalide';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                InkWell(
                  onTap: pickDate,
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Date',
                      suffixIcon: Icon(Icons.calendar_today_outlined),
                    ),
                    child: Text(formatDate(date)),
                  ),
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<StatutReparation>(
                  initialValue: statut,
                  decoration: const InputDecoration(labelText: 'Statut'),
                  items: StatutReparation.values
                      .map(
                        (value) => DropdownMenuItem(
                          value: value,
                          child: Text(value.label),
                        ),
                      )
                      .toList(),
                  onChanged: (value) => statut = value!,
                ),
                const SizedBox(height: 14),
                vehiclesState.when(
                  loading: () => const LinearProgressIndicator(),
                  error: (error, _) => Text(error.toString()),
                  data: (vehicles) => DropdownButtonFormField<int>(
                    initialValue: vehiculeId,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Véhicule'),
                    items: vehicles
                        .map(
                          (vehicle) => DropdownMenuItem(
                            value: vehicle.id,
                            child: Text(
                              '${vehicle.immatriculation} • ${vehicle.nomComplet}',
                            ),
                          ),
                        )
                        .toList(),
                    validator: (value) => value == null ? 'Champ requis' : null,
                    onChanged: (value) => vehiculeId = value,
                  ),
                ),
                const SizedBox(height: 14),
                mechanicsState.when(
                  loading: () => const LinearProgressIndicator(),
                  error: (error, _) => Text(error.toString()),
                  data: (mechanics) => DropdownButtonFormField<int>(
                    initialValue: mecanicienId,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Mécanicien'),
                    items: mechanics
                        .map(
                          (mechanic) => DropdownMenuItem(
                            value: mechanic.id,
                            child: Text(mechanic.nomComplet),
                          ),
                        )
                        .toList(),
                    validator: (value) => value == null ? 'Champ requis' : null,
                    onChanged: (value) => mecanicienId = value,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      saveAction: FilledButton.icon(
        onPressed: saving ? null : save,
        icon: saving
            ? const SizedBox.square(
                dimension: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.save_outlined),
        label: const Text('Enregistrer'),
      ),
    );
  }

  String? requiredField(String? value) =>
      value == null || value.trim().isEmpty ? 'Champ requis' : null;
}
