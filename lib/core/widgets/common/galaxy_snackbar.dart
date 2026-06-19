import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

/// Snackbar that stays readable on the dark galaxy shell (avoids default light/white bar).
void showGalaxySnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: QuizGalaxyTokens.bgLight,
      elevation: 8,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        side: BorderSide(color: QuizGalaxyTokens.glassBorder),
      ),
      content: Text(
        message,
        style: GoogleFonts.exo2(
          color: QuizGalaxyTokens.textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 1.25,
        ),
      ),
    ),
  );
}
