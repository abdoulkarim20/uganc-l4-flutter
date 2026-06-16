import 'package:flutter/material.dart';

class GarageFormDialog extends StatelessWidget {
  const GarageFormDialog({
    super.key,
    required this.title,
    required this.content,
    required this.cancelAction,
    required this.saveAction,
  });

  final String title;
  final Widget content;
  final VoidCallback? cancelAction;
  final Widget saveAction;

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 700;
    return Dialog(
      alignment: mobile ? Alignment.bottomCenter : Alignment.center,
      insetPadding: mobile
          ? EdgeInsets.zero
          : const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 680,
          maxHeight: MediaQuery.sizeOf(context).height * (mobile ? .92 : .86),
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(20, mobile ? 14 : 22, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (mobile) ...[
                Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Theme.of(context).dividerColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(height: 14),
              ],
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Fermer',
                    onPressed: cancelAction,
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Flexible(child: content),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: cancelAction,
                      child: const Text('Annuler'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: saveAction),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
