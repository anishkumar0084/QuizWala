import 'package:dio/dio.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/network/token_refresh_service.dart';

/// Registered before [ErrorInterceptor] so on 401 it refreshes the token and retries cleanly.
/// On 401, attempts one token refresh and retries the request; otherwise forwards the error.
class TokenRefreshInterceptor extends Interceptor {
  TokenRefreshInterceptor({
    required Dio dio,
    required TokenRefreshService tokenRefreshService,
  }) : _dio = dio,
       _refresh = tokenRefreshService;

  static const String _retriedKey = 'qw_token_retried';

  final Dio _dio;
  final TokenRefreshService _refresh;

  bool _skipRefresh(RequestOptions ro) {
    final String p = ro.path;
    return p == ApiConstants.login ||
        p == ApiConstants.register ||
        p == ApiConstants.authRefreshToken ||
        p == ApiConstants.authLogout ||
        p == ApiConstants.mobilePublicConfig;
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }
    final RequestOptions ro = err.requestOptions;
    if (_skipRefresh(ro) || ro.extra[_retriedKey] == true) {
      return handler.next(err);
    }
    final bool ok = await _refresh.refreshAccessToken();
    if (!ok) {
      return handler.next(err);
    }
    ro.extra[_retriedKey] = true;
    try {
      final Response<dynamic> response = await _dio.fetch(ro);
      return handler.resolve(response);
    } on DioException catch (e) {
      return handler.next(e);
    } on Object {
      return handler.next(err);
    }
  }
}
