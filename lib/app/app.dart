import 'dart:async' show unawaited;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/router/app_navigator_keys.dart';
import 'package:nebula_quiz_ai/app/router/app_router.dart';
import 'package:nebula_quiz_ai/app/theme/app_theme.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:nebula_quiz_ai/core/firebase/fcm_foreground_handler.dart';
import 'package:nebula_quiz_ai/core/notifications/notification_inbox_notifier.dart';
import 'package:nebula_quiz_ai/core/notifications/push_token_sync_service.dart';
import 'package:nebula_quiz_ai/core/locale/app_locale_provider.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/core/firebase/fcm_topic_sync.dart';
import 'package:nebula_quiz_ai/core/config/app_remote_gate.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';

class QuizWalaApp extends ConsumerStatefulWidget {
  const QuizWalaApp({super.key});

  @override
  ConsumerState<QuizWalaApp> createState() => _QuizWalaAppState();
}

class _QuizWalaAppState extends ConsumerState<QuizWalaApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (!kIsWeb) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        FcmForegroundHandler.register(
          onRecordForInbox: (RemoteMessage message) {
            ref.read(notificationInboxNotifierProvider.notifier).recordRemoteMessage(message);
          },
        );
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (!kIsWeb) {
      FcmForegroundHandler.unregister();
    }
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      final AdRuntimeConfig cfg = ref.read(adRuntimeConfigProvider);
      unawaited(
        cfg.refreshFromApi(ref.read(apiClientProvider)).then((_) async {
          await syncDefaultFcmTopic(
            topic: cfg.defaultFcmTopic,
            prefs: ref.read(sharedPreferencesProvider),
          );
        }),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AuthState>(authNotifierProvider, (AuthState? previous, AuthState next) {
      if (next is AuthAuthenticated && previous is! AuthAuthenticated) {
        final PushTokenSyncService push = ref.read(pushTokenSyncServiceProvider);
        push.ensureTokenRefreshHook();
        unawaited(push.syncToBackend());
      }
    });
    final GoRouter router = ref.watch(goRouterProvider);
    final Locale? appLocale = ref.watch(appLocaleProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: appScaffoldMessengerKey,
      onGenerateTitle: (BuildContext context) => AppLocalizations.of(context).appTitle,
      theme: AppTheme.dark(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.dark,
      locale: appLocale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      builder: (BuildContext context, Widget? child) {
        return AppRemoteGate(child: child ?? const SizedBox.shrink());
      },
    );
  }
}
