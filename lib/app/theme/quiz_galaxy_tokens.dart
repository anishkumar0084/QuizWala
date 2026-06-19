import 'package:flutter/material.dart';

/// Single source of truth for **QuizGalaxy** visual constants.
///
/// Extracted from `quizgalaxy-app.html` `:root` and `.app` / splash CSS;
/// extended with `quizwala-developer-doc.md` §6 palette where the HTML
/// reuses the same values.
///
/// Prefer [AppColors] / [AppGradients] in widgets; they delegate here.
abstract final class QuizGalaxyTokens {
  QuizGalaxyTokens._();

  // —— :root (HTML) ——
  static const Color bg0 = Color(0xFF07021A);
  static const Color purple = Color(0xFF7C3AED);
  static const Color pink = Color(0xFFEC4899);
  static const Color cyan = Color(0xFF06B6D4);
  static const Color gold = Color(0xFFF59E0B);
  static const Color green = Color(0xFF10B981);
  static const Color red = Color(0xFFEF4444);

  /// `rgba(255,255,255,0.08)` glass fill — visible on galaxy gradient.
  static const Color glassFill = Color(0x14FFFFFF);

  /// `rgba(255,255,255,0.14)` glass border
  static const Color glassBorder = Color(0x24FFFFFF);

  /// Primary readable white `rgba(255,255,255,0.9)`
  static const Color textPrimary = Color(0xE6FFFFFF);

  /// Secondary copy — subtitles, labels (`rgba(255,255,255,0.58)`). WCAG AA on bg0.
  static const Color textMuted = Color(0x94FFFFFF);

  /// Tertiary / decorative only (`rgba(255,255,255,0.50)`). Not for small body text.
  static const Color textDim = Color(0x80FFFFFF);

  /// Card corner `--r`
  static const double radiusCard = 18;

  // —— Developer doc §6 (canvas mid/light) ——
  static const Color bgMid = Color(0xFF0F0630);
  static const Color bgLight = Color(0xFF160845);

  /// HTML `.header-info h2 span`
  static const Color purpleLight = Color(0xFFA78BFA);

  // —— HTML `.app` shell (4-stop, 160deg) ——
  static const Color appShell0 = Color(0xFF12064A);
  static const Color appShell1 = Color(0xFF0A0225);
  static const Color appShell2 = Color(0xFF0D1640);
  static const Color appShell3 = Color(0xFF080220);

  // —— HTML splash / onboard / result backdrop (160deg, 3-stop) ——
  static const Color atmosphere0 = Color(0xFF0D0330);
  static const Color atmosphere1 = Color(0xFF07021A);
  static const Color atmosphere2 = Color(0xFF0A1640);

  // —— Motion (doc §6 + HTML screen transitions) ——
  static const Duration transitionScreen = Duration(milliseconds: 400);
  static const Duration transitionOpacity = Duration(milliseconds: 300);
  static const Duration barFill = Duration(milliseconds: 1500);
  static const Duration buttonPress = Duration(milliseconds: 300);

  /// HTML `.screen` uses `cubic-bezier(0.4,0,0.2,1)` → Material “standard”
  static const Curve screenCurve = Curves.fastOutSlowIn;
}
