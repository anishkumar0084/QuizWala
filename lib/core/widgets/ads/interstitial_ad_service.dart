import 'dart:async';

import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';

/// Loads full-screen interstitials; uses [AdRuntimeConfig] for remote ids + ads master switch.
class InterstitialAdService {
  InterstitialAdService({required AdRuntimeConfig runtime}) : _runtime = runtime;

  final AdRuntimeConfig _runtime;
  InterstitialAd? _ad;
  bool _loading = false;
  Completer<bool>? _loadCompleter;

  /// Returns true if an ad is currently loaded and ready to show.
  bool get isAdLoaded => _ad != null;

  /// Preloads an interstitial ad. Returns a future that completes with true if the ad loads successfully,
  /// or false if it fails or is disabled.
  Future<bool> preload() async {
    if (!_runtime.interstitialAdsEnabled) {
      return false;
    }
    final String adUnitId = _runtime.interstitialUnitId;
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
      await InterstitialAd.load(
        adUnitId: adUnitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (InterstitialAd ad) {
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

  /// Shows loaded ad and completes when dismissed or if none loaded.
  Future<void> showIfReady({void Function()? onDisplayed}) async {
    final InterstitialAd? ad = _ad;
    if (ad == null) {
      return;
    }
    _ad = null;
    final Completer<void> done = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (InterstitialAd a) {
        onDisplayed?.call();
      },
      onAdDismissedFullScreenContent: (InterstitialAd a) {
        a.dispose();
        if (!done.isCompleted) {
          done.complete();
        }
      },
      onAdFailedToShowFullScreenContent: (InterstitialAd a, AdError e) {
        a.dispose();
        if (!done.isCompleted) {
          done.complete();
        }
      },
    );
    ad.show();
    await done.future;
  }

  void dispose() {
    _ad?.dispose();
    _ad = null;
    _loading = false;
  }
}
