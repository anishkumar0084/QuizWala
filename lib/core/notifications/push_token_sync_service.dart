import 'dart:async' show unawaited;

import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart' show TargetPlatform;
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/network/api_client.dart';

/// Sends the FCM device token to your API after login (backend can store it for targeted pushes).
///
/// Safe no-op if the endpoint is not implemented yet (errors are swallowed).
class PushTokenSyncService {
  PushTokenSyncService(this._apiClient);

  final ApiClient _apiClient;

  bool _refreshHooked = false;

  void ensureTokenRefreshHook() {
    if (kIsWeb || _refreshHooked) {
      return;
    }
    _refreshHooked = true;
    FirebaseMessaging.instance.onTokenRefresh.listen((String token) {
      unawaited(_postToken(token));
    });
  }

  Future<void> syncToBackend() async {
    if (kIsWeb) {
      return;
    }
    try {
      final String? token = await FirebaseMessaging.instance.getToken();
      if (token == null || token.isEmpty) {
        return;
      }
      await _postToken(token);
    } on Object {
      // No token (simulator, etc.)
    }
  }

  Future<void> _postToken(String token) async {
    try {
      await _apiClient.post<dynamic>(
        ApiConstants.registerFcmToken,
        data: <String, String>{
          'token': token,
          'platform': _platformLabel(),
        },
      );
    } on DioException {
      // 404 until backend ships the route — ignore
    } on Object {
      // ignore
    }
  }

  static String _platformLabel() {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return 'ios';
    }
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'android';
    }
    return 'other';
  }
}
