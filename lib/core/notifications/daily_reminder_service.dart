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

/// Schedules repeating local notifications:
/// 1. Morning reminder at 9:00 AM device local time
/// 2. Evening streak-saver reminder at 8:00 PM (20:00) to maximize daily retention
class DailyReminderService {
  DailyReminderService(this._prefs);

  final SharedPreferences _prefs;

  static const int _notificationId = 901;
  static const int _eveningNotificationId = 902;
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
      await _plugin.cancel(_eveningNotificationId);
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
        description: 'Reminder to play your daily QuizWala challenge and save your streak',
        importance: Importance.high,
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

    // 1. Morning 9:00 AM Reminder
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime nextMorning = tz.TZDateTime(tz.local, now.year, now.month, now.day, 9);
    if (!nextMorning.isAfter(now)) {
      nextMorning = nextMorning.add(const Duration(days: 1));
    }

    // 2. Evening 8:00 PM (20:00) Streak-Saver Reminder
    tz.TZDateTime nextEvening = tz.TZDateTime(tz.local, now.year, now.month, now.day, 20);
    if (!nextEvening.isAfter(now)) {
      nextEvening = nextEvening.add(const Duration(days: 1));
    }

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      _channelId,
      'Daily quiz',
      channelDescription: 'QuizWala daily reminder',
      importance: Importance.high,
      priority: Priority.high,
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
      nextMorning,
      details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.wallClockTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );

    final bool isHindi = WidgetsBinding.instance.platformDispatcher.locale.languageCode == 'hi';
    final String eveningTitle = isHindi ? '🔥 आपकी स्ट्रीक टूटने वाली है!' : '🔥 Don\'t lose your daily streak!';
    final String eveningBody = isHindi
        ? 'आज का 2-मिनट क्विज़ खेलें और बोनस जेम्स क्लेम करें!'
        : 'Play a quick 2-minute quiz now to keep your streak and claim today\'s bonus gems!';

    await _plugin.zonedSchedule(
      _eveningNotificationId,
      eveningTitle,
      eveningBody,
      nextEvening,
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
