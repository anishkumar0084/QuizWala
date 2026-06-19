import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Subscribes to the admin-configured default FCM topic; unsubscribes from the previous one.
Future<void> syncDefaultFcmTopic({
  required String topic,
  required SharedPreferences prefs,
}) async {
  if (kIsWeb) {
    return;
  }
  final String next = topic.trim();
  if (next.isEmpty) {
    return;
  }
  final String? previous = prefs.getString(StorageKeys.subscribedFcmTopic);
  if (previous == next) {
    return;
  }
  if (previous != null && previous.isNotEmpty && previous != next) {
    try {
      await FirebaseMessaging.instance.unsubscribeFromTopic(previous);
    } on Object {
      // Non-fatal — stale topic subscription is acceptable offline.
    }
  }
  try {
    await FirebaseMessaging.instance.subscribeToTopic(next);
    await prefs.setString(StorageKeys.subscribedFcmTopic, next);
  } on Object {
    // Simulator / missing Play Services — non-fatal.
  }
}
