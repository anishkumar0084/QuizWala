import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/rewarded_ad_service.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/features/home/presentation/home_notifier.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// Shows a rewarded ad, then grants gems via `POST /profile/me/rewarded-ad-bonus`.
Future<void> runRewardedAdForGems({
  required BuildContext context,
  required WidgetRef ref,
  required String placement,
}) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  final AdRuntimeConfig cfg = ref.read(adRuntimeConfigProvider);
  if (!cfg.rewardedAdsEnabled || cfg.rewardedUnitId.isEmpty) {
    if (context.mounted) {
      showGalaxySnackBar(context, l10n.errorGeneric);
    }
    return;
  }

  final RewardedAdService ads = ref.read(rewardedAdServiceProvider);

  if (!ads.isAdLoaded) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext ctx) {
        return Center(
          child: Card(
            color: QuizGalaxyTokens.bgMid,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: QuizGalaxyTokens.glassBorder),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const CircularProgressIndicator(color: QuizGalaxyTokens.cyan),
                  const SizedBox(height: 16),
                  Text(
                    'Loading Ad...',
                    style: GoogleFonts.exo2(
                      color: QuizGalaxyTokens.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    final bool loaded = await ads.preload().timeout(
      const Duration(seconds: 10),
      onTimeout: () => false,
    );

    if (context.mounted) {
      Navigator.of(context, rootNavigator: true).pop();
    }

    if (!loaded) {
      if (context.mounted) {
        showGalaxySnackBar(context, l10n.errorGeneric);
      }
      return;
    }
  }

  if (!context.mounted) {
    return;
  }

  await ads.showIfReady(
    onUserEarnedReward: () async {
      unawaited(ref.read(analyticsServiceProvider).logRewardedAdCompleted(placement: placement));
      final int? gems = await ref.read(profileNotifierProvider.notifier).claimRewardedAdBonus();
      ref.invalidate(homeNotifierProvider);
      if (!context.mounted) {
        return;
      }
      if (gems != null && gems > 0) {
        showGalaxySnackBar(context, l10n.rewardedAdGemsGranted(gems));
      } else {
        showGalaxySnackBar(context, l10n.rewardedAdLimitReached);
      }
      unawaited(ads.preload());
    },
  );
}
