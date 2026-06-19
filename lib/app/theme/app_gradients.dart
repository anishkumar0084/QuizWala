import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/app/theme/app_colors.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

/// Gradients from `quizgalaxy-app.html` (`.app`, splash, CTA bars).
abstract class AppGradients {
  AppGradients._();

  /// HTML `.app` — main shell behind tab content.
  static const LinearGradient galaxyAppShell = LinearGradient(
    begin: Alignment(-0.85, -1.0),
    end: Alignment(0.85, 1.0),
    colors: <Color>[
      QuizGalaxyTokens.appShell0,
      QuizGalaxyTokens.appShell1,
      QuizGalaxyTokens.appShell2,
      QuizGalaxyTokens.appShell3,
    ],
    stops: <double>[0.0, 0.35, 0.70, 1.0],
  );

  /// HTML `.splash` / `.onboard` / `.result-screen` background.
  static const LinearGradient galaxyAtmosphere = LinearGradient(
    begin: Alignment(-0.85, -1.0),
    end: Alignment(0.85, 1.0),
    colors: <Color>[
      QuizGalaxyTokens.atmosphere0,
      QuizGalaxyTokens.atmosphere1,
      QuizGalaxyTokens.atmosphere2,
    ],
    stops: <double>[0.0, 0.5, 1.0],
  );

  /// Legacy name — use [galaxyAppShell] for new code.
  static const LinearGradient scaffoldPremium = galaxyAppShell;

  /// Primary CTA: HTML `.btn-primary` — `linear-gradient(90deg,#7c3aed,#06b6d4)`.
  static const LinearGradient heroMesh = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: <Color>[QuizGalaxyTokens.purple, QuizGalaxyTokens.cyan],
  );

  /// HTML `.btn-login` / `.ob-btn` / `.btn-signup` — `linear-gradient(90deg,#7c3aed,#ec4899)`.
  static const LinearGradient ctaPurplePink = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: <Color>[QuizGalaxyTokens.purple, QuizGalaxyTokens.pink],
  );

  /// Streak / “done” day ring: `linear-gradient(135deg,#f59e0b,#ef4444)`.
  static const LinearGradient streakFire = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[QuizGalaxyTokens.gold, QuizGalaxyTokens.red],
  );

  /// Challenge card feel: purple → cyan (stronger than HTML translucent fill).
  static const LinearGradient dailyChallenge = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[
      Color(0xFF7C3AED),
      Color(0xFF5B21B6),
      Color(0xFF0891B2),
    ],
    stops: <double>[0.0, 0.45, 1.0],
  );

  /// Result / celebration header — atmosphere + brand (was custom mesh).
  static const LinearGradient resultWin = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[
      QuizGalaxyTokens.atmosphere0,
      AppColors.primary,
      QuizGalaxyTokens.appShell2,
    ],
    stops: <double>[0.0, 0.45, 1.0],
  );
}
