import 'dart:math';

import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/storage/secure_storage.dart';

/// Generates and persists a stable device identifier stored in
/// flutter_secure_storage (encrypted) rather than SharedPreferences.
///
/// This ID is sent as `X-Device-Id` on every API request and is used by
/// the backend to enforce single-device-per-account sessions.
class DeviceIdService {
  DeviceIdService(this._secure);

  final SecureStorage _secure;

  Future<String> getOrCreate() async {
    final String? existing = await _secure.read(StorageKeys.deviceId);
    if (existing != null && existing.length >= 32) {
      return existing;
    }
    // Generate 32-byte (64-char hex) cryptographically random ID.
    final String id = _randomHex(32);
    await _secure.write(StorageKeys.deviceId, id);
    return id;
  }

  static String _randomHex(int byteCount) {
    final Random r = Random.secure();
    final StringBuffer sb = StringBuffer();
    for (int i = 0; i < byteCount; i++) {
      sb.write(r.nextInt(256).toRadixString(16).padLeft(2, '0'));
    }
    return sb.toString();
  }
}
