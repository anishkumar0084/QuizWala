import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/app/router/app_navigator_keys.dart';
import 'package:nebula_quiz_ai/core/notifications/notification_deep_link.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// Foreground push UI + cold-start / background tap navigation via [message.data].
///
/// **Admin / backend payload (data map):**
/// - `route` — optional in-app path, e.g. `/home`, `/home/daily-quiz` (see [_allowedRoute]).
/// - `title`, `body` — optional when sending a data-only message (no [RemoteMessage.notification]).
class FcmForegroundHandler {
  FcmForegroundHandler._();

  static StreamSubscription<RemoteMessage>? _onMessageSub;
  static StreamSubscription<RemoteMessage>? _onOpenSub;
  static void Function(RemoteMessage message)? _onRecordForInbox;

  static void register({void Function(RemoteMessage message)? onRecordForInbox}) {
    if (kIsWeb) {
      return;
    }
    unregister();
    _onRecordForInbox = onRecordForInbox;
    _onMessageSub = FirebaseMessaging.onMessage.listen(_onForeground);
    _onOpenSub = FirebaseMessaging.onMessageOpenedApp.listen(_onOpened);
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_consumeInitialMessage()));
  }

  /// Waits for splash + [AuthNotifier.checkAuthStatus] routing so we do not overwrite that navigation.
  static Future<void> _consumeInitialMessage() async {
    await Future<void>.delayed(const Duration(milliseconds: 1800));
    final RemoteMessage? message = await FirebaseMessaging.instance.getInitialMessage();
    if (message != null) {
      _onOpened(message);
    }
  }

  static void unregister() {
    _onMessageSub?.cancel();
    _onOpenSub?.cancel();
    _onMessageSub = null;
    _onOpenSub = null;
    _onRecordForInbox = null;
  }

  static void _recordForInbox(RemoteMessage message) {
    try {
      _onRecordForInbox?.call(message);
    } on Object {
      // Never break FCM UX if inbox persistence fails.
    }
  }

  static void _onForeground(RemoteMessage message) {
    _recordForInbox(message);
    final ScaffoldMessengerState? messenger = appScaffoldMessengerKey.currentState;
    if (messenger == null) {
      return;
    }
    final BuildContext? navCtx = appRootNavigatorKey.currentContext;
    final String openLabel = navCtx != null ? AppLocalizations.of(navCtx).fcmOpenAction : 'Open';

    final String title =
        message.notification?.title ?? message.data['title']?.toString() ?? 'NebulaQuiz AI';
    final String body = message.notification?.body ?? message.data['body']?.toString() ?? '';
    final String? route = message.data['route']?.toString();
    final String text = body.isNotEmpty ? '$title — $body' : title;

    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF160845), // QuizGalaxyTokens.bgLight
        elevation: 8,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          side: BorderSide(color: Color(0x24FFFFFF)), // QuizGalaxyTokens.glassBorder
        ),
        content: Text(
          text,
          maxLines: 4,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Color(0xE6FFFFFF), // QuizGalaxyTokens.textPrimary
            fontSize: 14,
            fontWeight: FontWeight.w600,
            height: 1.25,
          ),
        ),
        action: route != null && route.isNotEmpty && isNebulaQuizNotificationRoute(route)
            ? SnackBarAction(
                label: openLabel,
                textColor: const Color(0xFF06B6D4), // QuizGalaxyTokens.cyan
                onPressed: () => _navigateToRoute(route),
              )
            : null,
      ),
    );
  }

  static void _onOpened(RemoteMessage message) {
    _recordForInbox(message);
    final String? route = message.data['route']?.toString();
    if (route == null || route.isEmpty) {
      return;
    }
    _navigateToRoute(route);
  }

  static void _navigateToRoute(String route) {
    if (!isNebulaQuizNotificationRoute(route)) {
      return;
    }
    final BuildContext? ctx = appRootNavigatorKey.currentContext;
    if (ctx == null || !ctx.mounted) {
      return;
    }
    GoRouter.of(ctx).go(route);
  }

}
