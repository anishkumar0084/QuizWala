import 'package:dio/dio.dart';

/// Maps [DioException] to user-facing messages (never raw Dio debug text).
abstract final class DioErrorUtil {
  static String messageFrom(DioException e, String fallback) {
    final int? status = e.response?.statusCode;
    if (status == 429) {
      return messageFromBody(e) ??
          'Too many requests. Please wait a moment and try again.';
    }
    if (status != null && status >= 500) {
      return messageFromBody(e) ?? 'Server error. Please try again later.';
    }
    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return 'Network error. Check your connection and try again.';
    }
    return messageFromBody(e) ?? fallback;
  }

  static String? messageFromBody(DioException e) {
    final Object? data = e.response?.data;
    if (data is Map<String, dynamic>) {
      final Object? m = data['message'];
      if (m is String && m.isNotEmpty) {
        return m;
      }
    }
    return null;
  }

  static String? codeFromBody(DioException e) {
    final Object? data = e.response?.data;
    if (data is Map<String, dynamic>) {
      final Object? c = data['code'];
      if (c is String && c.isNotEmpty) {
        return c;
      }
    }
    return e.response?.statusCode?.toString();
  }
}
