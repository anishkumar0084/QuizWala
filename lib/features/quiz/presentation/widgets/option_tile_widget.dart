import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/utils/formula_formatter.dart';

/// HTML `.qs-opt` — glass option row with letter badge.
class OptionTileWidget extends StatelessWidget {
  const OptionTileWidget({
    super.key,
    required this.label,
    required this.onTap,
    this.showResult = false,
    this.isSelected = false,
    this.isCorrect = false,
    this.indexLabel,
    this.eliminated = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool showResult;
  final bool isSelected;
  final bool isCorrect;
  final String? indexLabel;
  final bool eliminated;

  @override
  Widget build(BuildContext context) {
    final _OptionStyle style = _resolveStyle();

    final Widget tile = Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: showResult || eliminated
              ? null
              : () {
                  HapticFeedback.selectionClick();
                  onTap();
                },
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          child: AnimatedContainer(
            duration: QuizGalaxyTokens.buttonPress,
            curve: QuizGalaxyTokens.screenCurve,
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
              color: style.background,
              border: Border.all(color: style.border, width: 1.5),
              boxShadow: style.glow,
            ),
            child: Opacity(
              opacity: eliminated ? 0.5 : 1,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  if (indexLabel != null) ...<Widget>[
                    Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: style.letterBackground,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        indexLabel!,
                        style: GoogleFonts.exo2(
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                          color: style.letterColor,
                          height: 1,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: Text(
                      FormulaFormatter.format(label),
                      style: GoogleFonts.exo2(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        height: 1.35,
                        color: style.textColor,
                        decoration: eliminated ? TextDecoration.lineThrough : null,
                        decorationColor: QuizGalaxyTokens.textMuted,
                      ),
                    ),
                  ),
                  if (showResult && isCorrect)
                    const Icon(Icons.check_circle_rounded, color: QuizGalaxyTokens.green, size: AppDimensions.iconMd),
                  if (showResult && isSelected && !isCorrect)
                    const Icon(Icons.cancel_rounded, color: QuizGalaxyTokens.red, size: AppDimensions.iconMd),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    return tile.animate().fadeIn(duration: 160.ms).slideX(
          begin: 0.03,
          end: 0,
          curve: Curves.easeOutCubic,
        );
  }

  _OptionStyle _resolveStyle() {
    if (showResult && isCorrect) {
      return _OptionStyle(
        background: QuizGalaxyTokens.green.withValues(alpha: 0.2),
        border: QuizGalaxyTokens.green.withValues(alpha: 0.7),
        letterBackground: QuizGalaxyTokens.green.withValues(alpha: 0.4),
        letterColor: Colors.white,
        textColor: Colors.white,
        glow: <BoxShadow>[
          BoxShadow(
            color: QuizGalaxyTokens.green.withValues(alpha: 0.25),
            blurRadius: 12,
          ),
        ],
      );
    }
    if (showResult && isSelected && !isCorrect) {
      return _OptionStyle(
        background: QuizGalaxyTokens.red.withValues(alpha: 0.2),
        border: QuizGalaxyTokens.red.withValues(alpha: 0.7),
        letterBackground: QuizGalaxyTokens.red.withValues(alpha: 0.4),
        letterColor: Colors.white,
        textColor: Colors.white,
        glow: <BoxShadow>[
          BoxShadow(
            color: QuizGalaxyTokens.red.withValues(alpha: 0.22),
            blurRadius: 12,
          ),
        ],
      );
    }
    if (eliminated) {
      return const _OptionStyle(
        background: QuizGalaxyTokens.glassFill,
        border: QuizGalaxyTokens.glassBorder,
        letterBackground: Color(0x14FFFFFF),
        letterColor: QuizGalaxyTokens.textMuted,
        textColor: QuizGalaxyTokens.textMuted,
      );
    }
    if (isSelected) {
      return _OptionStyle(
        background: QuizGalaxyTokens.purple.withValues(alpha: 0.15),
        border: QuizGalaxyTokens.purple.withValues(alpha: 0.4),
        letterBackground: QuizGalaxyTokens.purple.withValues(alpha: 0.35),
        letterColor: Colors.white,
        textColor: Colors.white,
        glow: <BoxShadow>[
          BoxShadow(
            color: QuizGalaxyTokens.purple.withValues(alpha: 0.2),
            blurRadius: 10,
          ),
        ],
      );
    }
    return const _OptionStyle(
      background: QuizGalaxyTokens.glassFill,
      border: QuizGalaxyTokens.glassBorder,
      letterBackground: Color(0x14FFFFFF),
      letterColor: Colors.white,
      textColor: Colors.white,
    );
  }
}

class _OptionStyle {
  const _OptionStyle({
    required this.background,
    required this.border,
    required this.letterBackground,
    required this.letterColor,
    required this.textColor,
    this.glow,
  });

  final Color background;
  final Color border;
  final Color letterBackground;
  final Color letterColor;
  final Color textColor;
  final List<BoxShadow>? glow;
}
