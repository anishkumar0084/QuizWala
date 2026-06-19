import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

/// HTML `.qs-progress-bar` — purple → pink fill on glass track.
class QuizProgressBar extends StatelessWidget {
  const QuizProgressBar({super.key, required this.current, required this.total});

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    final double value = total == 0 ? 0 : (current + 1) / total;
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
      child: SizedBox(
        height: 8,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            ColoredBox(color: Colors.white.withValues(alpha: 0.1)),
            FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: value.clamp(0, 1),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: <Color>[QuizGalaxyTokens.purple, QuizGalaxyTokens.pink],
                  ),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
