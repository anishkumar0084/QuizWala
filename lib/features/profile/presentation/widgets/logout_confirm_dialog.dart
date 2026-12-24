import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_primary_button.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// Shows a beautiful, custom-themed dialog prompting the user to confirm logout.
///
/// Returns `true` if the user confirms, `false` or `null` otherwise.
Future<bool?> showLogoutConfirmDialog(BuildContext context) async {
  final AppLocalizations l10n = AppLocalizations.of(context);

  return showDialog<bool>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.65),
    builder: (BuildContext ctx) {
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
            border: Border.all(
              color: QuizGalaxyTokens.purple.withValues(alpha: 0.4),
              width: 1.5,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // Beautiful emoji exit icon with soft red glow background
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Color(0x22EF4444),
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      '🚪',
                      style: TextStyle(fontSize: 32),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.logoutConfirmTitle,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.exo2(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: QuizGalaxyTokens.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.logoutConfirmMessage,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.rajdhani(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: QuizGalaxyTokens.textMuted,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: GalaxyPrimaryButton(
                        label: l10n.cancel,
                        variant: GalaxyButtonVariant.secondary,
                        onPressed: () => Navigator.of(ctx).pop(false),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GalaxyPrimaryButton(
                        label: l10n.logoutConfirmButton,
                        variant: GalaxyButtonVariant.primary,
                        onPressed: () => Navigator.of(ctx).pop(true),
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
}
