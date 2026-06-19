import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:in_app_review/in_app_review.dart';
import 'package:nebula_quiz_ai/core/app_rating/app_store_constants.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens the native in-app review sheet when available, otherwise the store listing.
class AppRatingService {
  AppRatingService(this._prefs);

  final SharedPreferences _prefs;
  final InAppReview _inAppReview = InAppReview.instance;

  bool get hasRated => _prefs.getBool(StorageKeys.appRatingHasRated) == true;

  /// Native review prompt (Play Store / App Store). Falls back to [openStoreListing].
  Future<bool> requestReview() async {
    if (kIsWeb) {
      return openStoreListing();
    }
    try {
      if (await _inAppReview.isAvailable()) {
        await _inAppReview.requestReview();
        await _prefs.setBool(StorageKeys.appRatingHasRated, true);
        return true;
      }
    } catch (_) {
      // Fall through to store listing.
    }
    return openStoreListing();
  }

  /// Direct store listing — Play Store on Android, App Store sheet on iOS when possible.
  Future<bool> openStoreListing() async {
    if (kIsWeb) {
      return false;
    }
    try {
      await _inAppReview.openStoreListing();
      await _prefs.setBool(StorageKeys.appRatingHasRated, true);
      return true;
    } catch (_) {
      // Play Store HTTPS fallback (Android).
    }
    if (!Platform.isAndroid) {
      return false;
    }
    final Uri uri = Uri.parse(
      'https://play.google.com/store/apps/details?id=${AppStoreConstants.androidPackageId}',
    );
    try {
      if (await canLaunchUrl(uri)) {
        final bool ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
        if (ok) {
          await _prefs.setBool(StorageKeys.appRatingHasRated, true);
        }
        return ok;
      }
    } catch (_) {
      return false;
    }
    return false;
  }

  /// After a strong quiz score, prompt at milestones (3rd, 10th, 25th completion).
  bool shouldPromptAfterQuiz({
    required int correctCount,
    required int totalQuestions,
    required int completionCount,
  }) {
    if (hasRated) {
      return false;
    }
    final int lastMs = _prefs.getInt(StorageKeys.appRatingLastPromptMs) ?? 0;
    if (DateTime.now().millisecondsSinceEpoch - lastMs <
        const Duration(days: 30).inMilliseconds) {
      return false;
    }
    if (totalQuestions <= 0 || correctCount / totalQuestions < 0.8) {
      return false;
    }
    return completionCount == 3 || completionCount == 10 || completionCount == 25;
  }

  Future<void> markPromptShown() async {
    await _prefs.setInt(StorageKeys.appRatingLastPromptMs, DateTime.now().millisecondsSinceEpoch);
  }
}
