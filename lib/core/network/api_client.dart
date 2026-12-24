import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/constants/app_constants.dart';
import 'package:nebula_quiz_ai/core/network/interceptors/auth_interceptor.dart';
import 'package:nebula_quiz_ai/core/network/interceptors/device_id_interceptor.dart';
import 'package:nebula_quiz_ai/core/network/interceptors/error_interceptor.dart';
import 'package:nebula_quiz_ai/core/network/interceptors/logging_interceptor.dart';
import 'package:nebula_quiz_ai/core/network/interceptors/token_refresh_interceptor.dart';
import 'package:nebula_quiz_ai/core/network/token_refresh_service.dart';

class ApiClient {
  ApiClient({
    required DeviceIdInterceptor deviceIdInterceptor,
    required AuthInterceptor authInterceptor,
    required ErrorInterceptor errorInterceptor,
    required TokenRefreshService tokenRefreshService,
  }) : _dio = Dio(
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
       ) {
    _dio.interceptors.add(deviceIdInterceptor);
    _dio.interceptors.add(authInterceptor);
    _dio.interceptors.add(
      TokenRefreshInterceptor(dio: _dio, tokenRefreshService: tokenRefreshService),
    );
    _dio.interceptors.add(errorInterceptor);
    if (kDebugMode) {
      _dio.interceptors.add(LoggingInterceptor());
    }
  }

  final Dio _dio;

  Dio get dio => _dio;

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.get<T>(
      path,
      queryParameters: queryParameters,
      options: options,
    );
  }

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.put<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.patch<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.delete<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }
}
