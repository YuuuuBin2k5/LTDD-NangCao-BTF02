import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static final SecureStorage _instance = SecureStorage._internal();
  factory SecureStorage() => _instance;
  SecureStorage._internal();

  final _storage = const FlutterSecureStorage();

  static const _tokenKey = 'jwt_token';
  static const _refreshTokenKey = 'refresh_token';
  static const _userKey = 'user_data';

  Future<void> saveToken(String token) async => 
      await _storage.write(key: _tokenKey, value: token);

  Future<String?> getToken() async => 
      await _storage.read(key: _tokenKey);

  Future<void> saveRefreshToken(String token) async => 
      await _storage.write(key: _refreshTokenKey, value: token);

  Future<String?> getRefreshToken() async => 
      await _storage.read(key: _refreshTokenKey);

  Future<void> clearAll() async => await _storage.deleteAll();
}
