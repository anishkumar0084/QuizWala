import 'package:dio/dio.dart';
import 'package:nebula_quiz_ai/core/device/device_id_service.dart';

class DeviceIdInterceptor extends Interceptor {
  DeviceIdInterceptor(this._deviceIdService);

  final DeviceIdService _deviceIdService;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _deviceIdService.getOrCreate().then((String id) {
      options.headers['X-Device-Id'] = id;
      handler.next(options);
    });
  }
}
