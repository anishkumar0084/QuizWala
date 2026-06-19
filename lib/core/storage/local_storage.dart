import 'package:shared_preferences/shared_preferences.dart';

abstract class LocalStorage {
  Future<bool> getBool(String key);
  Future<void> setBool(String key, bool value);
  Future<String?> getString(String key);
  Future<void> setString(String key, String value);
  Future<void> remove(String key);
}

class LocalStorageImpl implements LocalStorage {
  LocalStorageImpl(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<bool> getBool(String key) async => _prefs.getBool(key) ?? false;

  @override
  Future<void> setBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  @override
  Future<String?> getString(String key) async => _prefs.getString(key);

  @override
  Future<void> setString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  @override
  Future<void> remove(String key) async {
    await _prefs.remove(key);
  }
}
