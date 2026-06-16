import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/widgets/detail_page_widgets.dart';
import '../../../../shared/widgets/error_display_widget.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../domain/entities/utilisateur_profile.dart';
import '../providers/auth_providers.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);
    return SafeArea(
      child: authState.when(
        loading: () => const LoadingWidget(),
        error: (error, _) => ErrorDisplayWidget(
          error: error,
          onRetry: () => ref.invalidate(authControllerProvider),
        ),
        data: (user) {
          if (user == null) return const SizedBox.shrink();
          final profileState = ref.watch(userProfileProvider(user.username));
          return Column(
            children: [
              _ProfileHeader(
                onRefresh: () =>
                    ref.invalidate(userProfileProvider(user.username)),
              ),
              Expanded(
                child: profileState.when(
                  loading: () =>
                      const LoadingWidget(message: 'Chargement du profil...'),
                  error: (error, _) => ErrorDisplayWidget(
                    error: error,
                    onRetry: () =>
                        ref.invalidate(userProfileProvider(user.username)),
                  ),
                  data: (profile) => _ProfileContent(profile: profile),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.onRefresh});
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(24, 18, 24, 18),
    child: Row(
      children: [
        IconButton(
          tooltip: 'Retour',
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/');
            }
          },
          icon: const Icon(Icons.arrow_back),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            'Mon profil',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
        ),
        IconButton.filledTonal(
          tooltip: 'Actualiser',
          onPressed: onRefresh,
          icon: const Icon(Icons.refresh),
        ),
      ],
    ),
  );
}

class _ProfileContent extends ConsumerWidget {
  const _ProfileContent({required this.profile});
  final UtilisateurProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displayName = profile.nomComplet.isEmpty
        ? profile.username
        : profile.nomComplet;
    final initial = displayName.isEmpty
        ? '?'
        : displayName.characters.first.toUpperCase();

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 34,
                  child: Text(
                    initial,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        displayName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        profile.role.isEmpty
                            ? 'Utilisateur Garagix'
                            : profile.role,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        DetailSection(
          title: 'Informations personnelles',
          child: InformationCard(
            values: {
              'Prénom': profile.prenom.isEmpty
                  ? 'Non renseigné'
                  : profile.prenom,
              'Nom': profile.nom.isEmpty ? 'Non renseigné' : profile.nom,
              'Téléphone': profile.telephone.isEmpty
                  ? 'Non renseigné'
                  : profile.telephone,
              'Nom d’utilisateur': profile.username,
              'Rôle': profile.role.isEmpty ? 'Aucun rôle' : profile.role,
            },
          ),
        ),
        const SizedBox(height: 24),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton.icon(
            onPressed: () => ref.read(authControllerProvider.notifier).logout(),
            icon: const Icon(Icons.logout),
            label: const Text('Déconnexion'),
          ),
        ),
      ],
    );
  }
}
