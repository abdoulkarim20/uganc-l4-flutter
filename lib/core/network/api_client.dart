import 'package:dio/dio.dart';

import '../constants/app_constants.dart';
import '../exceptions/app_exceptions.dart';
import '../storage/token_storage.dart';

class ApiClient {
  ApiClient(TokenStorage tokenStorage)
    : _dio = Dio(
        BaseOptions(
          baseUrl: AppConstants.apiBaseUrl,
          connectTimeout: AppConstants.connectTimeout,
          receiveTimeout: AppConstants.receiveTimeout,
          headers: const {
            'Content-Type': 'application/json',
            'ngrok-skip-browser-warning': 'true',
          },
        ),
      ) {
    _dio.interceptors.addAll([
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await tokenStorage.readToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
      ),
      LogInterceptor(
        requestBody: false,
        responseBody: false,
        logPrint: (value) {
          assert(() {
            // ignore: avoid_print
            print(value);
            return true;
          }());
        },
      ),
    ]);
  }

  final Dio _dio;

  Future<dynamic> get(String path) => _request(() => _dio.get(path));

  Future<dynamic> post(String path, {Object? data}) =>
      _request(() => _dio.post(path, data: data));

  Future<dynamic> put(String path, {Object? data}) =>
      _request(() => _dio.put(path, data: data));

  Future<void> delete(String path) async {
    await _request(() => _dio.delete(path));
  }

  Future<dynamic> _request(Future<Response<dynamic>> Function() call) async {
    try {
      return (await call()).data;
    } on DioException catch (error) {
      throw mapDioException(error);
    }
  }

  AppException mapDioException(DioException error) {
    final status = error.response?.statusCode;
    final apiMessage = _extractMessage(error.response?.data);
    if (status == 400) {
      return ValidationException(
        apiMessage ?? 'Les données envoyées sont invalides.',
        statusCode: status,
      );
    }
    if (status == 401 || status == 403) {
      return UnauthorizedException(
        apiMessage ?? 'Vous n’êtes pas autorisé à effectuer cette action.',
        statusCode: status,
      );
    }
    if (status == 404) {
      return NotFoundException(
        apiMessage ?? 'Élément introuvable.',
        statusCode: status,
      );
    }
    if (status != null && status >= 500) {
      return ServerException(
        apiMessage ?? 'Le serveur rencontre un problème.',
        statusCode: status,
      );
    }
    if (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout) {
      return const NetworkException('Connexion au serveur impossible.');
    }
    return UnknownException(
      apiMessage ?? 'Une erreur inattendue est survenue.',
      statusCode: status,
    );
  }

  String? _extractMessage(dynamic data) {
    if (data is Map && data['message'] is String) {
      return data['message'] as String;
    }
    return null;
  }
}
