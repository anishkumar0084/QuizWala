import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

/// HTML `.sec-label` — uppercase label + gradient rule.
class GalaxySectionLabel extends StatelessWidget {
  const GalaxySectionLabel({
    super.key,
    required this.text,
    this.leadingEmoji,
  });

  final String text;
  final String? leadingEmoji;

  @override
  Widget build(BuildContext context) {
    final String display = leadingEmoji != null ? '${leadingEmoji!} $text' : text;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.gutterGalaxy,
        4,
        AppDimensions.gutterGalaxy,
        10,
      ),
      child: Row(
        children: <Widget>[
          Text(
            display.toUpperCase(),
            style: GoogleFonts.exo2(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
              color: QuizGalaxyTokens.textMuted,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 1,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[
                    Color(0x667C3AED),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
