import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';

/// Lives hearts row — filled / empty SVG hearts (HTML `.hearts-row`).
class GalaxyHeartsRow extends StatelessWidget {
  const GalaxyHeartsRow({
    super.key,
    required this.filled,
    required this.max,
    this.iconSize = 18,
  });

  final int filled;
  final int max;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final int cap = max.clamp(1, 12);
    final int full = filled.clamp(0, cap);
    return Row(
      children: List<Widget>.generate(cap, (int i) {
        final bool on = i < full;
        return Padding(
          padding: const EdgeInsets.only(right: 4),
          child: GalaxyIcon(
            kind: on ? GalaxyIconKind.heart : GalaxyIconKind.heartOutline,
            size: iconSize,
            color: on ? QuizGalaxyTokens.red : QuizGalaxyTokens.textMuted.withValues(alpha: 0.45),
          ),
        );
      }),
    );
  }
}
