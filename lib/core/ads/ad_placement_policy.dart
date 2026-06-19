/// AdMob placement rules aligned with [Google AdMob policies](https://support.google.com/admob/answer/6128543):
/// natural breaks, no ads on auth/onboarding, optional rewarded opt-in only.
abstract class AdPlacementPolicy {
  AdPlacementPolicy._();

  /// Banner — bottom of scrollable main tabs (does not cover primary actions).
  static const String bannerHome = 'home_feed';
  static const String bannerLeaderboard = 'leaderboard';
  static const String bannerQuests = 'quests';
  static const String bannerProfile = 'profile';
  static const String bannerShop = 'shop';
  static const String bannerSettings = 'settings';

  /// Interstitial — after quiz completes, shown when leaving result → home (not mid-quiz).
  static const String interstitialQuizResultExit = 'quiz_result_exit';

  /// Rewarded — user taps; grant gems via API after [onUserEarnedReward].
  static const String rewardedResultSupport = 'result_screen';
  static const String rewardedShopGems = 'shop';
}
