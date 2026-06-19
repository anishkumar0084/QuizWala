/// Compile-time defaults when remote config not loaded yet.
abstract class FeatureFlags {
  FeatureFlags._();

  static const bool premiumSubscriptionEnabled = false;
  static const bool globalSearchEnabled = true;
}