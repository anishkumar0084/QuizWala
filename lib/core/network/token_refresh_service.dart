import 'package:dio/dio.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/constants/app_constants.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/storage/secure_storage.dart';

/// Refreshes the access JWT via `POST /auth/refresh-token` using a plain [Dio]
/// (no app interceptors) and updates secure storage. Coalesces concurrent calls.
class TokenRefreshService {
  TokenRefreshService(this._secure);

  final SecureStorage _secure;
  Future<bool>? _inFlight;

  Future<bool> refreshAccessToken() {
    _inFlight ??= _perform().whenComplete(() {
      _inFlight = null;
    });
    return _inFlight!;
  }

  Future<bool> _perform() async {
    final String? rt = await _secure.read(StorageKeys.refreshToken);
    if (rt == null || rt.isEmpty) {
      return false;
    }
    try {
      final Dio dio = Dio(
        BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: AppConstants.apiTimeout,
          receiveTimeout: AppConstants.apiTimeout,
          sendTimeout: AppConstants.apiTimeout,
          headers: <String, dynamic>{
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );
      final Response<dynamic> res = await dio.post<dynamic>(
        ApiConstants.authRefreshToken,
        data: <String, dynamic>{'refreshToken': rt},
      );
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        return false;
      }
      final String? at = data['accessToken'] as String?;
      if (at == null || at.isEmpty) {
        return false;
      }
      await _secure.write(StorageKeys.authToken, at);
      return true;
    } on Object {
      return false;
    }
  }
}
