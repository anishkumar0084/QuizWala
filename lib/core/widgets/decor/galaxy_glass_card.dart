import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

/// HTML `.glow-card` / `.mini-card` — glass panel on the galaxy gradient.
///
/// Uses a **tinted surface** instead of [BackdropFilter] so text stays sharp on
/// Android (stacked backdrop blurs can make the whole home look blurred).
class GalaxyGlassCard extends StatelessWidget {
  const GalaxyGlassCard({
    super.key,
    required this.child,
    this.margin = const EdgeInsets.fromLTRB(
      AppDimensions.gutterGalaxy,
      0,
      AppDimensions.gutterGalaxy,
      14,
    ),
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = QuizGalaxyTokens.radiusCard,
    this.borderColor = QuizGalaxyTokens.glassBorder,
    this.fillColor = QuizGalaxyTokens.glassFill,
  });

  final Widget child;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color borderColor;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: borderColor),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[
                Colors.white.withValues(alpha: 0.13),
                fillColor,
              ],
            ),
          ),
          child: Padding(
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}
