import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/app_rating/app_rating_service.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_primary_button.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// Star picker → in-app review / Play Store (4–5★) or thank-you (1–3★).
Future<void> showRateAppDialog(BuildContext context, {required WidgetRef ref}) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  final AppRatingService rating = ref.read(appRatingServiceProvider);

  await showDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.65),
    builder: (BuildContext ctx) {
      int stars = 0;
      return StatefulBuilder(
        builder: (BuildContext ctx2, void Function(void Function()) setLocal) {
          return Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.symmetric(horizontal: 24),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[Color(0xFA12064A), Color(0xFC07021A)],
                ),
                border: Border.all(color: QuizGalaxyTokens.purple.withValues(alpha: 0.4), width: 1.5),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Text(
                      l10n.rateAppTitle,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.exo2(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: QuizGalaxyTokens.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      l10n.rateAppSubtitle,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.rajdhani(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: QuizGalaxyTokens.textMuted,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.rateSelectStars,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.exo2(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: QuizGalaxyTokens.textMuted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List<Widget>.generate(5, (int i) {
                        final int n = i + 1;
                        final bool on = stars >= n;
                        return IconButton(
                          onPressed: () => setLocal(() => stars = n),
                          icon: Icon(
                            on ? Icons.star_rounded : Icons.star_outline_rounded,
                            color: on ? QuizGalaxyTokens.gold : QuizGalaxyTokens.textMuted,
                            size: 32,
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: TextButton(
                            onPressed: () => Navigator.of(ctx2).pop(),
                            child: Text(
                              l10n.rateAppLater,
                              style: GoogleFonts.exo2(
                                color: QuizGalaxyTokens.textMuted,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 2,
                          child: GalaxyPrimaryButton(
                            label: l10n.rateAppButton,
                            enabled: stars >= 1,
                            onPressed: stars >= 1
                                ? () {
                                    Navigator.of(ctx2).pop();
                                    unawaited(_submitRating(context, rating: rating, l10n: l10n, stars: stars));
                                  }
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

Future<void> _submitRating(
  BuildContext context, {
  required AppRatingService rating,
  required AppLocalizations l10n,
  required int stars,
}) async {
  if (stars >= 4) {
    final bool ok = await rating.requestReview();
    if (!context.mounted) {
      return;
    }
    if (!ok) {
      showGalaxySnackBar(context, l10n.rateAppStoreUnavailable);
    }
    return;
  }
  if (context.mounted) {
    showGalaxySnackBar(context, l10n.rateAppThanksFeedback);
  }
}
