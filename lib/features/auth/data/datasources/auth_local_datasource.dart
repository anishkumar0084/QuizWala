import 'dart:convert';

import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/storage/local_storage.dart';
import 'package:nebula_quiz_ai/core/storage/secure_storage.dart';
import 'package:nebula_quiz_ai/features/auth/data/models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheToken(String token);
  Future<String?> getToken();
  Future<void> cacheRefreshToken(String token);
  Future<String?> getRefreshToken();
  Future<void> removeRefreshToken();
  Future<void> clearToken();
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();
  Future<void> clearUser();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl(this._secureStorage, this._localStorage);

  final SecureStorage _secureStorage;
  final LocalStorage _localStorage;

  static const String _userKey = 'cached_user_json';

  @override
  Future<void> cacheToken(String token) => _secureStorage.write(StorageKeys.authToken, token);

  @override
  Future<String?> getToken() => _secureStorage.read(StorageKeys.authToken);

  @override
  Future<void> cacheRefreshToken(String token) =>
      _secureStorage.write(StorageKeys.refreshToken, token);

  @override
  Future<String?> getRefreshToken() => _secureStorage.read(StorageKeys.refreshToken);

  @override
  Future<void> removeRefreshToken() => _secureStorage.delete(StorageKeys.refreshToken);

  @override
  Future<void> clearToken() async {
    await _secureStorage.delete(StorageKeys.authToken);
    await _secureStorage.delete(StorageKeys.refreshToken);
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    await _localStorage.setString(_userKey, jsonEncode(user.toJson()));
  }

  @override
  Future<UserModel?> getCachedUser() async {
    final raw = await _localStorage.getString(_userKey);
    if (raw == null || raw.isEmpty) return null;
    final map = jsonDecode(raw) as Map<String, dynamic>;
    return UserModel.fromJson(map);
  }

  @override
  Future<void> clearUser() => _localStorage.remove(_userKey);
}
