import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  const TokenStorage(this.storage);

  static const tokenKey = 'garage_access_token';
  final FlutterSecureStorage storage;

  Future<String?> readToken() => storage.read(key: tokenKey);

  Future<void> saveToken(String token) =>
      storage.write(key: tokenKey, value: token);

  Future<void> deleteToken() => storage.delete(key: tokenKey);
}
