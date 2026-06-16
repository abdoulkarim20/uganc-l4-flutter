import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client_provider.dart';
import '../../../dashboard/presentation/dashboard_provider.dart';
import '../../../reparations/presentation/providers/reparation_providers.dart';
import '../../../reparations/presentation/providers/reparation_reference_providers.dart';
import '../../data/datasources/auth_remote_data_source.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/restore_session.dart';
import '../../domain/usecases/get_user_profile.dart';
import '../../domain/entities/utilisateur_profile.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>(
  (ref) => AuthRemoteDataSource(ref.watch(apiClientProvider)),
);
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(
    ref.watch(authRemoteDataSourceProvider),
    ref.watch(tokenStorageProvider),
  ),
);
final loginProvider = Provider<Login>(
  (ref) => Login(ref.watch(authRepositoryProvider)),
);
final logoutProvider = Provider<Logout>(
  (ref) => Logout(ref.watch(authRepositoryProvider)),
);
final restoreSessionProvider = Provider<RestoreSession>(
  (ref) => RestoreSession(ref.watch(authRepositoryProvider)),
);
final getUserProfileProvider = Provider<GetUserProfile>(
  (ref) => GetUserProfile(ref.watch(authRepositoryProvider)),
);

final userProfileProvider = FutureProvider.family<UtilisateurProfile, String>(
  (ref, username) => ref.watch(getUserProfileProvider).call(username),
);

final authControllerProvider = AsyncNotifierProvider<AuthController, AuthUser?>(
  AuthController.new,
);

class AuthController extends AsyncNotifier<AuthUser?> {
  @override
  Future<AuthUser?> build() => ref.watch(restoreSessionProvider).call();

  Future<bool> login(String username, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(loginProvider).call(username, password),
    );
    if (!state.hasError) _clearBusinessData();
    return !state.hasError;
  }

  Future<void> logout() async {
    await ref.read(logoutProvider).call();
    _clearBusinessData();
    state = const AsyncData(null);
  }

  void _clearBusinessData() {
    ref.invalidate(reparationMecaniciensProvider);
    ref.invalidate(reparationVehiculesProvider);
    ref.invalidate(reparationsProvider);
    ref.invalidate(dashboardProvider);
  }
}
