import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

abstract class AppDimensions {
  AppDimensions._();

  static const double paddingXs = 4;
  static const double paddingSm = 8;
  static const double paddingMd = 16;
  static const double paddingLg = 24;
  static const double paddingXl = 32;

  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 24;
  static const double radiusFull = 999;

  /// HTML `--r` glass cards.
  static const double radiusGalaxyCard = QuizGalaxyTokens.radiusCard;

  /// HTML `.btn-primary` pill.
  static const double radiusGalaxyButton = 40;

  /// Horizontal inset for full-bleed sections (HTML `14px` card margins).
  static const double gutterGalaxy = 14;

  static const double iconSm = 20;
  static const double iconMd = 24;
  static const double iconLg = 32;
  static const double iconXl = 48;

  static const double borderThin = 2;
}
