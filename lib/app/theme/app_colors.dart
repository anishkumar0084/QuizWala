import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

/// QuizWala brand colors — aligned with **QuizGalaxy** HTML + developer doc §6.
abstract class AppColors {
  AppColors._();

  static const Color primary = QuizGalaxyTokens.purple;
  static const Color primaryLight = QuizGalaxyTokens.purpleLight;
  static const Color primaryDeep = Color(0xFF5B21B6);
  static const Color secondary = QuizGalaxyTokens.pink;
  static const Color accent = QuizGalaxyTokens.gold;
  static const Color success = QuizGalaxyTokens.green;
  static const Color error = QuizGalaxyTokens.red;

  static const Color backgroundLight = Color(0xFFF5F6FC);
  static const Color backgroundDark = QuizGalaxyTokens.bg0;

  /// Deepest canvas (`--bg0` / doc `bgDark`).
  static const Color backgroundBrand = QuizGalaxyTokens.bg0;

  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = QuizGalaxyTokens.bgLight;

  static const Color textPrimaryLight = Color(0xFF1A1A2E);
  static const Color textPrimaryDark = QuizGalaxyTokens.textPrimary;

  static const Color textMutedLight = Color(0xFF6B7280);
  static const Color textMutedDark = QuizGalaxyTokens.textMuted;

  static const Color onSurfaceVariantLight = Color(0xFF5C6370);
  static const Color onSurfaceVariantDark = QuizGalaxyTokens.textMuted;

  /// Galaxy “cyan” accent for links / secondary emphasis.
  static const Color accentCyan = QuizGalaxyTokens.cyan;

  /// Secondary labels / subtitles on dark galaxy UI.
  static Color textSecondary(BuildContext context) => textMuted(context);

  /// Decorative tertiary (timestamps in dense UI, divider hints).
  static Color textTertiary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? QuizGalaxyTokens.textDim
        : textMutedLight.withValues(alpha: 0.85);
  }

  static Color textMuted(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? textMutedDark : textMutedLight;
  }
}
