import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/utils/formula_formatter.dart';

/// HTML `.qs-question` — prominent Exo 2 headline in a glass panel.
class QuestionCardWidget extends StatelessWidget {
  const QuestionCardWidget({super.key, required this.questionText});

  final String questionText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.paddingMd),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        border: Border.all(color: QuizGalaxyTokens.glassBorder, width: 1.5),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Colors.white.withValues(alpha: 0.1),
            QuizGalaxyTokens.glassFill,
          ],
        ),
      ),
      child: Text(
        FormulaFormatter.format(questionText),
        style: GoogleFonts.exo2(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          height: 1.4,
          color: QuizGalaxyTokens.textPrimary,
        ),
      ),
    ).animate().fadeIn(duration: 220.ms).slideY(begin: 0.03, end: 0, curve: Curves.easeOutCubic);
  }
}
