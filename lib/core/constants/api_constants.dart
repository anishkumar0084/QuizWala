import 'package:flutter/foundation.dart';

/// REST paths are relative to [baseUrl] (include `/v1` in `API_BASE_URL`).
///
/// **Physical phone / tablet:** `127.0.0.1` is the device itself, not your PC —
/// you will get connection refused. Use your PC's LAN IPv4 on the same Wi‑Fi,
/// e.g. `flutter run --dart-define=API_BASE_URL=http://192.168.1.42:3001/v1`
/// (ensure the backend listens on `0.0.0.0`, which QuizWala backend does).
///
/// **USB debugging:** run `adb reverse tcp:3001 tcp:3001` then use
/// `http://127.0.0.1:3001/v1` from the device.
///
/// **Android emulator:** use `http://10.0.2.2:3001/v1` (`10.0.2.2` = host loopback).
///
/// **Release builds:** pass the production API base, e.g.
/// `flutter build apk --dart-define=API_BASE_URL=https://api.example.com/v1`
///
/// ### FCM (implement on backend when ready)
/// - `POST [registerFcmToken]` — `Authorization: Bearer <access_token>`
/// - Body: `{ "token": "<fcm_token>", "platform": "android"|"ios"|"other" }`
/// - App ignores failures until this route exists.
/// - `route` (optional): in-app path, e.g. `/home`, `/home/daily-quiz`
/// - `title`, `body` (optional): used for data-only messages in foreground snackbar
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = kReleaseMode
      ? 'https://quizapi.apncodix.com/v1'
      : String.fromEnvironment(
          'API_BASE_URL',
          defaultValue: 'http://192.168.29.28:3001/v1',
        );

  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String authRefreshToken = '/auth/refresh-token';
  static const String authLogout = '/auth/logout';
  static const String categories = '/categories';
  static const String questions = '/quiz/questions';
  static const String dailyChallenge = '/quiz/daily-challenge';
  /// No questions — only `{ alreadyCompleted: boolean }` for banners.
  static const String dailyChallengeStatus = '/quiz/daily-challenge/status';
  static const String submitScore = '/quiz/score';
  static const String quizHistory = '/quiz/history';
  static const String submitQuiz = '/quiz/submit';
  static const String mistakesCount = '/quiz/mistakes-count';
  static const String practiceMistakes = '/quiz/practice-mistakes';
  static const String categoryStats = '/quiz/category-stats';
  static const String quizChallenges = '/quiz/challenges';
  static const String leaderboard = '/leaderboard';
  static const String leaderboardMyRank = '/leaderboard/my-rank';
  /// GET list + POST claim `{questId}` (authenticated).
  static const String quests = '/quests';
  /// Public: `{ onlineInBattle: number }` — Socket.IO `/battle` namespace connections.
  static const String battleStats = '/battle/stats';
  static String questClaim(String questId) =>
      '/quests/${Uri.encodeComponent(questId.trim())}/claim';

  static const String profile = '/profile/me';
  static const String profileAvatar = '/profile/me/avatar';
  static const String profileAchievements = '/profile/me/achievements';

  /// POST — grants gems once per UTC day (see backend `DAILY_REWARD_GEMS`).
  static const String profileDailyRewardClaim = '/profile/me/daily-reward/claim';

  /// POST after user completes a rewarded ad (gems, daily cap).
  static const String profileRewardedAdBonus = '/profile/me/rewarded-ad-bonus';

  static const String profileShopPurchase = '/profile/me/shop/purchase';
  static const String profileShopConsume = '/profile/me/shop/consume';

  static const String search = '/search';

  static String searchPlayer(String userId) =>
      '/search/players/${Uri.encodeComponent(userId.trim())}';

  /// Store device token for logged-in user (see class doc).
  static const String registerFcmToken = '/profile/me/fcm-token';

  // ── Forgot-password flow ────────────────────────────────────────────────
  /// POST { email } → sends OTP to inbox.
  static const String authForgotPassword = '/auth/forgot-password';

  /// POST { email, otp } → verifies OTP, returns { valid: true }.
  static const String authVerifyOtp = '/auth/verify-otp';

  /// POST { email, otp, newPassword } → resets password.
  static const String authResetPassword = '/auth/reset-password';

  // ── Social auth ──────────────────────────────────────────────────────────
  /// POST { idToken } → Google OAuth token exchange, returns JWT.
  static const String authGoogle = '/auth/google';

  /// Public: ads on/off + AdMob unit IDs (admin panel). No auth.
  static const String mobilePublicConfig = '/config/mobile';

  static const String studyGoals = '/config/study-goals';

  static const String paymentsStatus = '/payments/status';
  static const String paymentsOrders = '/payments/orders';
  static const String paymentsTestComplete = '/payments/test-complete';

  // ── Monetization ─────────────────────────────────────────────────────────
  static const String monetizationNudge = '/monetization/nudge';
  static const String monetizationTrack = '/monetization/track';

  // ── RevenueCat Config ──────────────────────────────────────────────────
  /// RevenueCat Public API Key for Android. Replace with real key from RevenueCat dashboard.
  static const String revenueCatApiKeyAndroid = 'goog_AbhqATFFpagmymUFOASkwzImldm';
  /// RevenueCat Public API Key for iOS. Replace with real key from RevenueCat dashboard.
  static const String revenueCatApiKeyIOS = 'appl_placeholder_api_key';

  // ── Community Links ──────────────────────────────────────────────────────
  /// Official Telegram Community channel for quizzes, notes, and announcements.
  static const String telegramChannelUrl = 'https://t.me/nebulaquizai';
}
