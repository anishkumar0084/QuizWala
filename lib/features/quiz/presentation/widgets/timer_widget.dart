import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/constants/app_constants.dart';

/// HTML `.qs-timer-ring` — cyan → gold → red as time runs out.
class TimerWidget extends StatelessWidget {
  const TimerWidget({super.key, required this.secondsLeft});

  final int secondsLeft;

  static const int _warnThreshold = 6;
  static const int _dangerThreshold = 3;

  Color _ringColor() {
    if (secondsLeft <= _dangerThreshold) {
      return QuizGalaxyTokens.red;
    }
    if (secondsLeft < _warnThreshold) {
      return QuizGalaxyTokens.gold;
    }
    return QuizGalaxyTokens.cyan;
  }

  @override
  Widget build(BuildContext context) {
    final Color accent = _ringColor();
    const int maxSec = AppConstants.quizSecondsPerQuestion;
    final double progress = maxSec == 0 ? 0 : (secondsLeft / maxSec).clamp(0.0, 1.0);
    final bool danger = secondsLeft <= _dangerThreshold;

    return SizedBox(
      width: 72,
      height: 72,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 5,
              backgroundColor: Colors.white.withValues(alpha: 0.08),
              color: accent,
              strokeCap: StrokeCap.round,
            ),
          ),
          Text(
            '$secondsLeft',
            style: GoogleFonts.exo2(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              height: 1,
            ),
          ),
        ],
      ),
    )
        .animate(target: danger ? 1 : 0)
        .shake(hz: 3, curve: Curves.easeInOut, duration: 500.ms);
  }
}
