import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

/// Shows an adaptive banner when [adUnitId] is non-empty.
class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({super.key, required this.adUnitId});

  final String adUnitId;

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _ad;
  bool _loading = false;
  bool _loaded = false;
  double? _adHeight;
  double? _lastLoadedWidth;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final double screenWidth = MediaQuery.sizeOf(context).width;
    if (_lastLoadedWidth != screenWidth) {
      _lastLoadedWidth = screenWidth;
      _loadAdaptiveAd(screenWidth);
    }
  }

  Future<void> _loadAdaptiveAd(double screenWidth) async {
    if (widget.adUnitId.isEmpty || _loading) return;

    setState(() {
      _loading = true;
    });

    try {
      final AnchoredAdaptiveBannerAdSize? size =
          await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
              screenWidth.toInt());

      if (size == null) {
        setState(() {
          _loading = false;
        });
        return;
      }

      await _ad?.dispose();

      _ad = BannerAd(
        adUnitId: widget.adUnitId,
        size: size,
        request: const AdRequest(),
        listener: BannerAdListener(
          onAdLoaded: (Ad ad) {
            if (!mounted) return;
            setState(() {
              _ad = ad as BannerAd;
              _loaded = true;
              _loading = false;
              _adHeight = size.height.toDouble();
            });
          },
          onAdFailedToLoad: (Ad ad, LoadAdError error) {
            ad.dispose();
            if (!mounted) return;
            setState(() {
              _ad = null;
              _loaded = false;
              _loading = false;
              _adHeight = 0;
            });
          },
        ),
      );

      await _ad!.load();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loaded = false;
      });
    }
  }

  @override
  void dispose() {
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.adUnitId.isEmpty || _ad == null || !_loaded) {
      return const SizedBox.shrink();
    }

    final double height = _adHeight ?? _ad!.size.height.toDouble();

    return AnimatedOpacity(
      opacity: _loaded ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 300),
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: QuizGalaxyTokens.glassFill,
          border: Border(
            top: BorderSide(
              color: QuizGalaxyTokens.glassBorder,
              width: 1.0,
            ),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              'ADVERTISEMENT',
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w800,
                color: QuizGalaxyTokens.textMuted.withValues(alpha: 0.7),
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 6),
            Center(
              child: SizedBox(
                height: height,
                width: _ad!.size.width.toDouble(),
                child: AdWidget(ad: _ad!),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
