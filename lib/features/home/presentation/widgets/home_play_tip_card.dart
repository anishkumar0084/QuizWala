import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_glass_card.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';

/// Short rotating tips — glass card at bottom of home.
class HomePlayTipCard extends StatelessWidget {
  const HomePlayTipCard({super.key, this.dense = false});

  final bool dense;

  static int _tipIndex(int dayOfYear, int count) {
    if (count <= 0) {
      return 0;
    }
    return dayOfYear % count;
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final DateTime now = DateTime.now();
    final int dayOfYear = now.difference(DateTime(now.year)).inDays;
    final List<String> tips = <String>[
      l10n.playTip1,
      l10n.playTip2,
      l10n.playTip3,
      l10n.playTip4,
      l10n.playTip5,
    ];
    final String text = tips[_tipIndex(dayOfYear, tips.length)];

    return GalaxyGlassCard(
      margin: const EdgeInsets.fromLTRB(
        AppDimensions.gutterGalaxy,
        0,
        AppDimensions.gutterGalaxy,
        AppDimensions.paddingSm,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMd,
        vertical: dense ? AppDimensions.paddingSm : AppDimensions.paddingSm + 4,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          GalaxyIcon(
            kind: GalaxyIconKind.spark,
            size: dense ? 20 : 22,
            color: QuizGalaxyTokens.purpleLight,
          ),
          const SizedBox(width: AppDimensions.paddingSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  l10n.playTipTitle,
                  style: GoogleFonts.exo2(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.2,
                    fontSize: dense ? 12 : 13,
                    color: QuizGalaxyTokens.textPrimary,
                  ),
                ),
                SizedBox(height: dense ? 2 : AppDimensions.paddingXs),
                Text(
                  text,
                  maxLines: dense ? 2 : 4,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.rajdhani(
                    color: QuizGalaxyTokens.textMuted,
                    height: 1.35,
                    fontSize: dense ? 12.5 : 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
