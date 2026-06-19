import 'dart:ui' show PlatformDispatcher;

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart'
    show FlutterError, TargetPlatform, defaultTargetPlatform, kDebugMode, kIsWeb;
import 'package:permission_handler/permission_handler.dart';
import 'package:nebula_quiz_ai/core/firebase/fcm_topics.dart';
import 'package:nebula_quiz_ai/core/firebase/firebase_messaging_entry.dart';
import 'package:nebula_quiz_ai/firebase_options.dart';

/// Initializes Firebase for Analytics, Crashlytics, and Cloud Messaging hooks.
/// Does not remove or replace your existing `firebase_options.dart` — re-run
/// FlutterFire CLI when you add platforms or rotate keys.
Future<void> bootstrapFirebase() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // Upload crash reports in release & profile; skip debug noise.
  await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(!kDebugMode);
  if (!kDebugMode) {
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
    PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }

  if (!kIsWeb) {
    if (defaultTargetPlatform == TargetPlatform.android) {
      await Permission.notification.request();
    }
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    try {
      await FirebaseMessaging.instance.subscribeToTopic(FcmTopics.general);
    } on Object {
      // Simulator / missing Play Services / network — non-fatal.
    }
  }

  await FirebaseAnalytics.instance.logAppOpen();
}
