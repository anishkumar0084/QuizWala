import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Typography: **Exo 2** (headings) + **Rajdhani** (body) per `quizgalaxy-app.html`
/// and `quizwala-developer-doc.md` §6.
abstract class AppTextStyles {
  AppTextStyles._();

  /// Legacy light theme (Poppins) — kept for light `ThemeData` until light Galaxy spec exists.
  static TextTheme lightTextTheme(Color textColor) {
    final nunito = GoogleFonts.nunitoTextTheme();
    final poppins = GoogleFonts.poppinsTextTheme(nunito);
    return poppins.copyWith(
      displayLarge: poppins.displayLarge?.copyWith(color: textColor),
      displayMedium: poppins.displayMedium?.copyWith(color: textColor),
      displaySmall: poppins.displaySmall?.copyWith(color: textColor),
      headlineLarge: poppins.headlineLarge?.copyWith(color: textColor, fontWeight: FontWeight.w700),
      headlineMedium: poppins.headlineMedium?.copyWith(color: textColor, fontWeight: FontWeight.w700),
      headlineSmall: poppins.headlineSmall?.copyWith(color: textColor, fontWeight: FontWeight.w600),
      titleLarge: poppins.titleLarge?.copyWith(color: textColor, fontWeight: FontWeight.w600),
      titleMedium: poppins.titleMedium?.copyWith(color: textColor),
      titleSmall: poppins.titleSmall?.copyWith(color: textColor),
      bodyLarge: poppins.bodyLarge?.copyWith(color: textColor),
      bodyMedium: poppins.bodyMedium?.copyWith(color: textColor),
      bodySmall: poppins.bodySmall?.copyWith(color: textColor),
      labelLarge: poppins.labelLarge?.copyWith(color: textColor),
    );
  }

  /// Dark Galaxy UI — Rajdhani body, Exo 2 display / headlines / titles.
  static TextTheme galaxyDarkTextTheme(Color textColor) {
    final TextTheme raj = GoogleFonts.rajdhaniTextTheme().apply(
      bodyColor: textColor,
      displayColor: textColor,
    );
    return raj.copyWith(
      displayLarge: GoogleFonts.exo2(
        fontSize: raj.displayLarge?.fontSize ?? 57,
        fontWeight: FontWeight.w900,
        color: textColor,
      ),
      displayMedium: GoogleFonts.exo2(
        fontSize: raj.displayMedium?.fontSize ?? 45,
        fontWeight: FontWeight.w900,
        color: textColor,
      ),
      displaySmall: GoogleFonts.exo2(
        fontSize: raj.displaySmall?.fontSize ?? 36,
        fontWeight: FontWeight.w800,
        color: textColor,
      ),
      headlineLarge: GoogleFonts.exo2(
        fontSize: raj.headlineLarge?.fontSize ?? 32,
        fontWeight: FontWeight.w800,
        color: textColor,
      ),
      headlineMedium: GoogleFonts.exo2(
        fontSize: raj.headlineMedium?.fontSize ?? 28,
        fontWeight: FontWeight.w800,
        color: textColor,
      ),
      headlineSmall: GoogleFonts.exo2(
        fontSize: raj.headlineSmall?.fontSize ?? 24,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
      titleLarge: GoogleFonts.exo2(
        fontSize: raj.titleLarge?.fontSize ?? 22,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
      titleMedium: GoogleFonts.exo2(
        fontSize: raj.titleMedium?.fontSize ?? 16,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      titleSmall: GoogleFonts.exo2(
        fontSize: raj.titleSmall?.fontSize ?? 14,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      labelLarge: GoogleFonts.rajdhani(
        fontSize: raj.labelLarge?.fontSize ?? 14,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
      labelMedium: GoogleFonts.rajdhani(
        fontSize: raj.labelMedium?.fontSize ?? 12,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      labelSmall: GoogleFonts.rajdhani(
        fontSize: raj.labelSmall?.fontSize ?? 11,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
    );
  }
}
