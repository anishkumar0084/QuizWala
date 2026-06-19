import 'dart:async';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';

typedef RewardEarned = void Function();

/// Loads and shows a rewarded ad once; uses [AdRuntimeConfig] for remote unit id + master switch.
class RewardedAdService {
  RewardedAdService({required AdRuntimeConfig runtime}) : _runtime = runtime;

  final AdRuntimeConfig _runtime;
  RewardedAd? _ad;
  bool _loading = false;
  Completer<bool>? _loadCompleter;

  /// Returns true if an ad is currently loaded and ready to show.
  bool get isAdLoaded => _ad != null;

  /// Preloads a rewarded ad. Returns a future that completes with true if the ad loads successfully,
  /// or false if it fails or is disabled.
  Future<bool> preload() async {
    if (!_runtime.rewardedAdsEnabled) {
      return false;
    }
    final String adUnitId = _runtime.rewardedUnitId;
    if (adUnitId.isEmpty) {
      return false;
    }

    if (_ad != null) {
      return true;
    }

    if (_loading && _loadCompleter != null) {
      return _loadCompleter!.future;
    }

    _loading = true;
    _loadCompleter = Completer<bool>();

    try {
      await RewardedAd.load(
        adUnitId: adUnitId,
        request: const AdRequest(),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (RewardedAd ad) {
            _ad = ad;
            _loading = false;
            _loadCompleter?.complete(true);
          },
          onAdFailedToLoad: (LoadAdError error) {
            _ad = null;
            _loading = false;
            _loadCompleter?.complete(false);
          },
        ),
      );
      return _loadCompleter!.future;
    } catch (_) {
      _ad = null;
      _loading = false;
      _loadCompleter?.complete(false);
      return false;
    }
  }

  Future<void> showIfReady({RewardEarned? onUserEarnedReward}) async {
    final RewardedAd? ad = _ad;
    if (ad == null) return;
    _ad = null;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (RewardedAd a) {
        a.dispose();
      },
      onAdFailedToShowFullScreenContent: (RewardedAd a, AdError error) {
        a.dispose();
      },
    );
    await ad.show(
      onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
        onUserEarnedReward?.call();
      },
    );
  }

  void dispose() {
    _ad?.dispose();
    _ad = null;
    _loading = false;
  }
}
