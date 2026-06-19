import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

class QwLoading extends StatelessWidget {
  const QwLoading({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const SizedBox(
              width: 44,
              height: 44,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: QuizGalaxyTokens.cyan,
                backgroundColor: QuizGalaxyTokens.glassFill,
              ),
            ),
            if (message != null) ...<Widget>[
              const SizedBox(height: AppDimensions.paddingMd),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: GoogleFonts.rajdhani(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: QuizGalaxyTokens.textMuted,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
