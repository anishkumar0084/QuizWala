import 'dart:async' show unawaited;

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/notifications/stored_push_notification.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _kMaxInboxItems = 50;

final notificationInboxNotifierProvider =
    NotifierProvider<NotificationInboxNotifier, List<StoredPushNotification>>(NotificationInboxNotifier.new);

class NotificationInboxNotifier extends Notifier<List<StoredPushNotification>> {
  @override
  List<StoredPushNotification> build() {
    final SharedPreferences prefs = ref.watch(sharedPreferencesProvider);
    return _read(prefs);
  }

  List<StoredPushNotification> _read(SharedPreferences prefs) {
    final String? raw = prefs.getString(StorageKeys.notificationInboxJson);
    return StoredPushNotification.decodeList(raw);
  }

  Future<void> _persist(SharedPreferences prefs, List<StoredPushNotification> list) async {
    await prefs.setString(StorageKeys.notificationInboxJson, StoredPushNotification.encodeList(list));
  }

  /// Call from FCM when a push is received or opened (dedupes by [RemoteMessage.messageId] when set).
  void recordRemoteMessage(RemoteMessage message) {
    final SharedPreferences prefs = ref.read(sharedPreferencesProvider);
    final StoredPushNotification incoming = StoredPushNotification.fromRemoteMessage(message);
    final List<StoredPushNotification> current = List<StoredPushNotification>.from(state);
    if (current.any((StoredPushNotification e) => e.id == incoming.id)) {
      return;
    }
    final List<StoredPushNotification> next = <StoredPushNotification>[
      incoming,
      ...current,
    ].take(_kMaxInboxItems).toList();
    unawaited(_persist(prefs, next));
    state = next;
  }

  void markAllRead() {
    if (state.isEmpty || state.every((StoredPushNotification e) => e.read)) {
      return;
    }
    final SharedPreferences prefs = ref.read(sharedPreferencesProvider);
    final List<StoredPushNotification> next =
        state.map((StoredPushNotification e) => e.copyWith(read: true)).toList();
    unawaited(_persist(prefs, next));
    state = next;
  }
}
