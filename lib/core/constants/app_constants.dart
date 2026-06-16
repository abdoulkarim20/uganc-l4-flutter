abstract final class AppConstants {
  static const appName = 'Atelier Pro';
  static const apiBaseUrl = 'https://e61f-154-125-86-56.ngrok-free.app/api';

  static const authPath = '/auth';
  static const utilisateursPath = '/utilisateurs';
  static const utilisateursProfilePath = '/utilisateurs/detail';
  static const mecaniciensPath = '/mecaniciens';
  static const vehiculesPath = '/vehicules';
  static const reparationsPath = '/reparations';

  static const connectTimeout = Duration(seconds: 15);
  static const receiveTimeout = Duration(seconds: 20);

  static const pagePadding = 24.0;
  static const animationDuration = Duration(milliseconds: 250);
}
