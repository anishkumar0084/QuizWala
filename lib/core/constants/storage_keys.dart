class StorageKeys {
  StorageKeys._();

  static const String authToken = 'auth_token';
  static const String refreshToken = 'refresh_token';
  static const String hasSeenOnboarding = 'has_seen_onboarding';

  /// Slug from study-goal screen (`neet`|`jee`|…) until consumed at signup or cleared.
  static const String pendingTargetExam = 'pending_target_exam';

  /// Last chosen target exam for home/personalization (design + future API sync).
  static const String userTargetExam = 'user_target_exam';
  static const String userId = 'user_id';
  static const String deviceId = 'device_id';

  /// When `false`, daily local notification is cancelled. Unset = enabled (default).
  static const String dailyReminderEnabled = 'daily_reminder_enabled';

  /// Quiz right/wrong SFX. Unset = enabled (default). Profile sound toggle persists this.
  static const String quizSfxEnabled = 'quiz_sfx_enabled';

  /// Incremented each time user reaches the result screen; used for interstitial frequency.
  static const String quizCompletionsForInterstitial = 'quiz_completions_for_interstitial';

  /// Full JSON blob from `GET /config/mobile`.
  static const String remoteMobileConfigJson = 'remote_mobile_config_json_v1';

  /// Cached JSON array of active study goals from `GET /config/study-goals`.
  static const String remoteStudyGoalsJson = 'remote_study_goals_json_v1';

  /// Last remote config from API (`/config/mobile`).
  static const String remoteAdsEnabled = 'remote_ads_enabled';
  static const String remoteBannerId = 'remote_admob_banner_id';
  static const String remoteRewardedId = 'remote_admob_rewarded_id';
  static const String remoteInterstitialId = 'remote_admob_interstitial_id';

  /// Epoch ms: until then the home profile nudge stays hidden after dismiss.
  static const String profileNudgeHiddenUntilMs = 'profile_nudge_hidden_until_ms';

  /// JSON array of [StoredPushNotification] for the in-app notification inbox.
  static const String notificationInboxJson = 'notification_inbox_json_v1';

  /// Last FCM topic subscribed via remote config.
  static const String subscribedFcmTopic = 'subscribed_fcm_topic_v1';

  /// Announcement banner hidden for this config revision (`updatedAt|title|body`).
  static const String announcementDismissedRevision = 'announcement_dismissed_revision_v1';

  /// User completed an in-app / store rating flow.
  static const String appRatingHasRated = 'app_rating_has_rated_v1';

  /// Epoch ms when the rating dialog was last shown automatically.
  static const String appRatingLastPromptMs = 'app_rating_last_prompt_ms_v1';

  /// When true, user joined or dismissed the Telegram banner on home screen.
  static const String telegramBannerDismissed = 'telegram_banner_dismissed_v1';
}
