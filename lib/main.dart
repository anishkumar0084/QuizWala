import 'dart:async' show unawaited;
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:nebula_quiz_ai/app/app.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/providers/bootstrap.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/firebase/firebase_bootstrap.dart';
import 'package:nebula_quiz_ai/core/firebase/fcm_topic_sync.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configure RevenueCat Purchases SDK
  if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
    try {
      await Purchases.configure(
        PurchasesConfiguration(
          Platform.isAndroid
              ? ApiConstants.revenueCatApiKeyAndroid
              : ApiConstants.revenueCatApiKeyIOS,
        ),
      );
    } catch (e) {
      debugPrint('RevenueCat initialization failed: $e');
    }
  }

  await bootstrapFirebase();
  final ProviderContainer container = await bootstrapRiverpodContainer();
  final AdRuntimeConfig adRuntime = container.read(adRuntimeConfigProvider);
  
  // Load local configurations immediately for instant startup
  adRuntime.loadFromPrefs();

  // Run network configurations in background
  unawaited(
    _runSafely('Config refresh', () async {
      await adRuntime.refreshFromApi(container.read(apiClientProvider));
      await syncDefaultFcmTopic(
        topic: adRuntime.defaultFcmTopic,
        prefs: container.read(sharedPreferencesProvider),
      );
    }),
  );

  if (adRuntime.adsEnabled) {
    unawaited(
      _runSafely('MobileAds initialization', MobileAds.instance.initialize),
    );
  }

  unawaited(
    _runSafely(
      'DailyReminder scheduling',
      () => container.read(dailyReminderServiceProvider).ensureScheduled(),
    ),
  );

  await SystemChrome.setPreferredOrientations(<DeviceOrientation>[DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const QuizWalaApp(),
    ),
  );
}

Future<void> _runSafely(String label, Future<void> Function() task) async {
  try {
    await task();
  } catch (e) {
    debugPrint('$label failed: $e');
  }
}
