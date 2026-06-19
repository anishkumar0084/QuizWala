import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Schedules a repeating local notification around 9:00 device local time.
class DailyReminderService {
  DailyReminderService(this._prefs);

  final SharedPreferences _prefs;

  static const int _notificationId = 901;
  static const String _channelId = 'nebulaquiz_daily';

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  /// `true` when reminders are on. Missing pref defaults to [true] (first install).
  bool get isReminderEnabled => _prefs.getBool(StorageKeys.dailyReminderEnabled) ?? true;

  Future<void> ensureScheduled() async {
    if (kIsWeb) {
      return;
    }
    if (!Platform.isAndroid && !Platform.isIOS) {
      return;
    }
    if (_prefs.getBool(StorageKeys.dailyReminderEnabled) == false) {
      await _plugin.cancel(_notificationId);
      return;
    }

    if (!_initialized) {
      const AndroidInitializationSettings androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
      const DarwinInitializationSettings iosInit = DarwinInitializationSettings();
      await _plugin.initialize(
        const InitializationSettings(android: androidInit, iOS: iosInit),
      );

      const AndroidNotificationChannel channel = AndroidNotificationChannel(
        _channelId,
        'Daily quiz',
        description: 'Reminder to play your daily NebulaQuiz AI challenge',
        importance: Importance.defaultImportance,
      );
      await _plugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(channel);

      await _plugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();

      await _plugin
          .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(alert: true, badge: true, sound: true);

      _initialized = true;
    }

    tz_data.initializeTimeZones();
    try {
      final TimezoneInfo info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } on Object {
      tz.setLocalLocation(tz.UTC);
    }

    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime next = tz.TZDateTime(tz.local, now.year, now.month, now.day, 9);
    if (!next.isAfter(now)) {
      next = next.add(const Duration(days: 1));
    }

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      _channelId,
      'Daily quiz',
      channelDescription: 'NebulaQuiz AI daily reminder',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );
    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();
    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    final AppLocalizations l10n = _l10nForPlatformLocale();
    await _plugin.zonedSchedule(
      _notificationId,
      l10n.dailyReminderNotificationTitle,
      l10n.dailyReminderNotificationBody,
      next,
      details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.wallClockTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  /// Call after user toggles reminders in Profile (or similar).
  Future<void> setEnabled(bool enabled) async {
    await _prefs.setBool(StorageKeys.dailyReminderEnabled, enabled);
    await ensureScheduled();
  }

  /// Uses the device locale (falls back to English) so scheduled text matches system language.
  AppLocalizations _l10nForPlatformLocale() {
    final Locale device = WidgetsBinding.instance.platformDispatcher.locale;
    Locale resolved = AppLocalizations.supportedLocales.first;
    for (final Locale supported in AppLocalizations.supportedLocales) {
      if (supported.languageCode == device.languageCode) {
        resolved = Locale(device.languageCode);
        break;
      }
    }
    return lookupAppLocalizations(resolved);
  }
}
