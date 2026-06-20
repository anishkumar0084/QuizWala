import 'dart:io' show Platform;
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
  if (Platform.isAndroid || Platform.isIOS) {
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
  adRuntime.refreshFromApi(container.read(apiClientProvider)).then((_) {
    syncDefaultFcmTopic(
      topic: adRuntime.defaultFcmTopic,
      prefs: container.read(sharedPreferencesProvider),
    );
  }).catchError((e) {
    debugPrint('Config refresh failed: $e');
  });

  if (adRuntime.adsEnabled) {
    MobileAds.instance.initialize().catchError((e) {
      debugPrint('MobileAds initialization failed: $e');
    });
  }
  
  container.read(dailyReminderServiceProvider).ensureScheduled().catchError((e) {
    debugPrint('DailyReminder scheduling failed: $e');
  });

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
