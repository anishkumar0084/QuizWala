import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_primary_button.dart';
import 'package:nebula_quiz_ai/core/utils/formula_formatter.dart';

Future<void> showQuizExplanationSheet(
  BuildContext context, {
  required String explanation,
  VoidCallback? onOpened,
}) {
  onOpened?.call();
  final AppLocalizations l10n = AppLocalizations.of(context);
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (BuildContext ctx) {
      return Padding(
        padding: EdgeInsets.fromLTRB(
          AppDimensions.paddingMd,
          AppDimensions.paddingMd,
          AppDimensions.paddingMd,
          MediaQuery.paddingOf(ctx).bottom + AppDimensions.paddingMd,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[
                Color(0xFA12064A),
                Color(0xFC07021A),
              ],
            ),
            border: Border.all(color: QuizGalaxyTokens.purple.withValues(alpha: 0.35), width: 1.5),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 24,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingLg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.paddingSm + 2,
                        vertical: AppDimensions.paddingXs,
                      ),
                      decoration: BoxDecoration(
                        gradient: AppGradients.ctaPurplePink,
                        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                      ),
                      child: Text(
                        l10n.explanationSheetBadge,
                        style: GoogleFonts.exo2(
                          color: QuizGalaxyTokens.textPrimary,
                          fontWeight: FontWeight.w800,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      icon: const Icon(Icons.close_rounded, color: QuizGalaxyTokens.textMuted),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingSm),
                Text(
                  l10n.explanationSheetTitle,
                  style: GoogleFonts.exo2(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: QuizGalaxyTokens.textPrimary,
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingMd),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.sizeOf(ctx).height * 0.42,
                  ),
                  child: SingleChildScrollView(
                    child: Text(
                      FormulaFormatter.format(explanation),
                      style: GoogleFonts.rajdhani(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 1.45,
                        color: QuizGalaxyTokens.textMuted,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingLg),
                GalaxyPrimaryButton(
                  label: l10n.gotIt,
                  onPressed: () => Navigator.of(ctx).pop(),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
