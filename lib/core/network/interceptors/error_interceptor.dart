import 'dart:async' show unawaited;

import 'package:dio/dio.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';

typedef UnauthorizedCallback = Future<void> Function();

class ErrorInterceptor extends Interceptor {
  ErrorInterceptor({this.onUnauthorized});

  final UnauthorizedCallback? onUnauthorized;

  bool _isAuthFlowPath(String path) {
    return path == ApiConstants.login ||
        path == ApiConstants.register ||
        path == ApiConstants.authRefreshToken ||
        path == ApiConstants.authLogout;
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final Response<dynamic>? response = err.response;
    final UnauthorizedCallback? cb = onUnauthorized;
    if (response?.statusCode == 401 &&
        cb != null &&
        !_isAuthFlowPath(err.requestOptions.path)) {
      unawaited(cb().catchError((Object _, StackTrace __) {}));
    }
    handler.next(err);
  }
}
