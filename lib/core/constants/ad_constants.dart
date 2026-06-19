/// AdMob unit IDs via `--dart-define` or run configuration (see `.env.example`).
abstract class AdConstants {
  AdConstants._();

  static const String bannerUnitId = String.fromEnvironment(
    'ADMOB_BANNER_ID',
    defaultValue: '',
  );

  static const String rewardedUnitId = String.fromEnvironment(
    'ADMOB_REWARDED_ID',
    defaultValue: '',
  );

  static const String interstitialUnitId = String.fromEnvironment(
    'ADMOB_INTERSTITIAL_ID',
    defaultValue: '',
  );
}
