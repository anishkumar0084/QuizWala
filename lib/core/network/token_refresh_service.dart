import 'package:dio/dio.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/constants/app_constants.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/storage/secure_storage.dart';

enum TokenRefreshStatus {
  success,
  invalidToken,
  networkError,
}

/// Refreshes the access JWT via `POST /auth/refresh-token` using a plain [Dio]
/// (no app interceptors) and updates secure storage. Coalesces concurrent calls.
class TokenRefreshService {
  TokenRefreshService(this._secure);

  final SecureStorage _secure;
  Future<TokenRefreshStatus>? _inFlightStatus;

  Future<bool> refreshAccessToken() async {
    final TokenRefreshStatus status = await refreshWithStatus();
    return status == TokenRefreshStatus.success;
  }

  Future<TokenRefreshStatus> refreshWithStatus() {
    _inFlightStatus ??= _performStatus().whenComplete(() {
      _inFlightStatus = null;
    });
    return _inFlightStatus!;
  }

  Future<TokenRefreshStatus> _performStatus() async {
    final String? rt = await _secure.read(StorageKeys.refreshToken);
    if (rt == null || rt.isEmpty) {
      return TokenRefreshStatus.invalidToken;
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
        return TokenRefreshStatus.invalidToken;
      }
      final String? at = data['accessToken'] as String?;
      if (at == null || at.isEmpty) {
        return TokenRefreshStatus.invalidToken;
      }
      await _secure.write(StorageKeys.authToken, at);
      return TokenRefreshStatus.success;
    } on DioException catch (e) {
      final int? code = e.response?.statusCode;
      if (code == 401 || code == 403 || code == 400) {
        return TokenRefreshStatus.invalidToken;
      }
      return TokenRefreshStatus.networkError;
    } on Object {
      return TokenRefreshStatus.networkError;
    }
  }
}
