import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/providers/auth_providers.dart';
import '../../core/theme/app_theme.dart';

const _destinations = [
  (path: 'reparations', label: 'Réparations', icon: Icons.build_outlined),
];

const _mobileDestinations = [
  (path: '', label: 'Accueil', icon: Icons.dashboard_outlined),
  (path: 'reparations', label: 'Réparations', icon: Icons.build_outlined),
];

class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.location, required this.child});
  final String location;
  final Widget child;

  int get selectedIndex {
    if (location == '/') return 0;
    final index = _destinations.indexWhere(
      (e) => location.startsWith('/${e.path}'),
    );
    return index < 0 ? 0 : index + 1;
  }

  void _go(BuildContext context, int index) =>
      context.go(index == 0 ? '/' : '/${_destinations[index - 1].path}');

  int get mobileSelectedIndex => location.startsWith('/reparations') ? 1 : 0;

  void _goMobile(BuildContext context, int index) {
    final path = _mobileDestinations[index].path;
    context.go(path.isEmpty ? '/' : '/$path');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).asData?.value;
    return LayoutBuilder(
      builder: (context, constraints) {
        final desktop = constraints.maxWidth >= 850;
        return Scaffold(
          body: Row(
            children: [
              if (desktop)
                NavigationRail(
                  backgroundColor: AppTheme.navy,
                  indicatorColor: const Color(0xFF202742),
                  selectedIconTheme: const IconThemeData(color: Colors.white),
                  unselectedIconTheme: const IconThemeData(
                    color: Color(0xFFBAC4DC),
                  ),
                  selectedLabelTextStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                  unselectedLabelTextStyle: const TextStyle(
                    color: Color(0xFFDCE3F2),
                    fontWeight: FontWeight.w600,
                  ),
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (i) => _go(context, i),
                  extended: constraints.maxWidth >= 1150,
                  minExtendedWidth: 220,
                  leading: Padding(
                    padding: EdgeInsets.fromLTRB(12, 18, 12, 28),
                    child: Container(
                      width: constraints.maxWidth >= 1150 ? 180 : 52,
                      height: 58,
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Image.asset(
                        'assets/images/garagix_logo.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  destinations: [
                    const NavigationRailDestination(
                      icon: Icon(Icons.dashboard_outlined),
                      selectedIcon: Icon(Icons.dashboard),
                      label: Text('Tableau de bord'),
                    ),
                    for (final type in _destinations)
                      NavigationRailDestination(
                        icon: Icon(type.icon),
                        label: Text(type.label),
                      ),
                  ],
                  trailing: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: IconButton(
                      tooltip: 'Se déconnecter',
                      onPressed: () =>
                          ref.read(authControllerProvider.notifier).logout(),
                      icon: const Icon(Icons.logout),
                      color: Colors.white,
                    ),
                  ),
                ),
              if (desktop) const VerticalDivider(width: 1),
              Expanded(
                child: Column(
                  children: [
                    if (user != null)
                      SafeArea(
                        top: !desktop,
                        bottom: false,
                        left: false,
                        right: false,
                        child: _TopActions(
                          username: user.username,
                          compact: !desktop,
                          onLogout: () => ref
                              .read(authControllerProvider.notifier)
                              .logout(),
                        ),
                      ),
                    Expanded(child: child),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: desktop
              ? null
              : NavigationBar(
                  selectedIndex: mobileSelectedIndex,
                  onDestinationSelected: (i) => _goMobile(context, i),
                  labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
                  destinations: [
                    for (final type in _mobileDestinations)
                      NavigationDestination(
                        icon: Icon(type.icon),
                        label: type.label,
                      ),
                  ],
                ),
        );
      },
    );
  }
}

enum _ProfileAction { profile, logout }

class _TopActions extends StatelessWidget {
  const _TopActions({
    required this.username,
    required this.compact,
    required this.onLogout,
  });

  final String username;
  final bool compact;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final initial = username.isEmpty
        ? '?'
        : username.characters.first.toUpperCase();
    return Container(
      height: 58,
      padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFD7DFEC))),
      ),
      child: Row(
        children: [
          if (compact)
            Image.asset(
              'assets/images/garagix_logo.png',
              width: 92,
              height: 38,
              fit: BoxFit.contain,
            ),
          const Spacer(),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Aucune nouvelle notification')),
            ),
            icon: const Badge(
              isLabelVisible: false,
              child: Icon(Icons.notifications_outlined),
            ),
          ),
          const SizedBox(width: 6),
          PopupMenuButton<_ProfileAction>(
            tooltip: 'Compte utilisateur',
            color: Colors.white,
            surfaceTintColor: Colors.transparent,
            position: PopupMenuPosition.under,
            offset: const Offset(0, 8),
            onSelected: (action) {
              switch (action) {
                case _ProfileAction.profile:
                  context.push('/profil');
                case _ProfileAction.logout:
                  onLogout();
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: _ProfileAction.profile,
                child: ListTile(
                  leading: Icon(Icons.person_outline),
                  title: Text('Mon profil'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              PopupMenuDivider(),
              PopupMenuItem(
                value: _ProfileAction.logout,
                child: ListTile(
                  leading: Icon(Icons.logout),
                  title: Text('Déconnexion'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
            child: Row(
              children: [
                CircleAvatar(
                  radius: 17,
                  child: Text(
                    initial,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
                if (!compact) ...[
                  const SizedBox(width: 9),
                  Text(
                    username,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.keyboard_arrow_down),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
