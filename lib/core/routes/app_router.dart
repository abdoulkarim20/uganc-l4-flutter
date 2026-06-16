import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/profile_page.dart';
import '../../features/auth/presentation/pages/session_loading_page.dart';
import '../../features/auth/presentation/providers/auth_providers.dart';
import '../../features/dashboard/presentation/dashboard_page.dart';
import '../../features/reparations/presentation/pages/reparation_list_page.dart';
import '../../features/reparations/presentation/pages/reparation_detail_page.dart';
import '../../shared/presentation/app_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authControllerProvider);
  return GoRouter(
    initialLocation: '/session',
    redirect: (context, state) {
      final onLogin = state.matchedLocation == '/login';
      final onSession = state.matchedLocation == '/session';
      if (authState.isLoading) return onSession ? null : '/session';
      final authenticated = authState.asData?.value != null;
      if (!authenticated) return onLogin ? null : '/login';
      if (onLogin || onSession) return '/';
      return null;
    },
    routes: [
      GoRoute(path: '/session', builder: (_, _) => const SessionLoadingPage()),
      GoRoute(path: '/login', builder: (_, _) => const LoginPage()),
      ShellRoute(
        builder: (context, state, child) =>
            AppShell(location: state.uri.path, child: child),
        routes: [
          GoRoute(path: '/', builder: (_, _) => const DashboardPage()),
          GoRoute(path: '/profil', builder: (_, _) => const ProfilePage()),
          GoRoute(
            path: '/reparations',
            builder: (_, _) => const ReparationListPage(),
          ),
          GoRoute(
            path: '/reparations/:id',
            builder: (_, state) => ReparationDetailPage(
              reparationId: int.parse(state.pathParameters['id']!),
            ),
          ),
        ],
      ),
    ],
  );
});
