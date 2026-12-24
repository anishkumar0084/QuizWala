import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/constants/app_constants.dart';

/// HTML `.qs-timer-ring` — cyan → gold → red as time runs out.
/// Enhanced with:
/// - Smooth continuous sweeping countdown progress (TweenAnimationBuilder).
/// - Soft color transitions (TweenAnimationBuilder<Color?>).
/// - Elastic bouncy pop on text countdown numbers (AnimatedSwitcher + elasticOut).
/// - Heartbeat/vibration urgency pulse animation when warning or danger.
class TimerWidget extends StatefulWidget {
  const TimerWidget({super.key, required this.secondsLeft});

  final int secondsLeft;

  @override
  State<TimerWidget> createState() => _TimerWidgetState();
}

class _TimerWidgetState extends State<TimerWidget> {
  static const int _warnThreshold = 6;
  static const int _dangerThreshold = 3;

  int _lastSeconds = AppConstants.quizSecondsPerQuestion;

  @override
  void initState() {
    super.initState();
    _lastSeconds = widget.secondsLeft;
  }

  @override
  void didUpdateWidget(covariant TimerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    _lastSeconds = oldWidget.secondsLeft;
  }

  Color _ringColor(int seconds) {
    if (seconds <= _dangerThreshold) {
      return QuizGalaxyTokens.red;
    }
    if (seconds < _warnThreshold) {
      return QuizGalaxyTokens.gold;
    }
    return QuizGalaxyTokens.cyan;
  }

  @override
  Widget build(BuildContext context) {
    const int maxSec = AppConstants.quizSecondsPerQuestion;

    // Detect if time was reset/increased (e.g. freeze power-up or next question)
    final bool timeIncreased = widget.secondsLeft > _lastSeconds;

    // Target progress of the timer
    final double progress = maxSec == 0 ? 0 : (widget.secondsLeft / maxSec).clamp(0.0, 1.0);

    // Set smooth linear duration for normal ticking, and fast duration for resets
    final Duration progressDuration = timeIncreased
        ? const Duration(milliseconds: 250)
        : const Duration(seconds: 1);
    final Curve progressCurve = timeIncreased ? Curves.easeOut : Curves.linear;

    final Color currentColor = _ringColor(widget.secondsLeft);
    final bool warning = widget.secondsLeft < _warnThreshold && widget.secondsLeft > _dangerThreshold;
    final bool danger = widget.secondsLeft <= _dangerThreshold;

    return TweenAnimationBuilder<Color?>(
      tween: ColorTween(
        begin: _ringColor(_lastSeconds),
        end: currentColor,
      ),
      duration: const Duration(milliseconds: 300),
      builder: (BuildContext context, Color? animatedColor, Widget? child) {
        final Color accent = animatedColor ?? currentColor;

        return TweenAnimationBuilder<double>(
          tween: Tween<double>(end: progress),
          duration: progressDuration,
          curve: progressCurve,
          builder: (BuildContext context, double animatedProgress, Widget? child) {
            final Widget timerBody = Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: accent.withValues(alpha: danger ? 0.35 : (warning ? 0.22 : 0.1)),
                    blurRadius: danger ? 16 : (warning ? 10 : 6),
                    spreadRadius: danger ? 3 : 0,
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  // Track background circular ring
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: 1.0,
                      strokeWidth: 5,
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                  // Outer glowing thick blurred indicator (Neon glow effect)
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: animatedProgress,
                      strokeWidth: 8,
                      color: accent.withValues(alpha: 0.3),
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                  // Sharp foreground progress ring
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: animatedProgress,
                      strokeWidth: 5,
                      color: accent,
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                  // Pop ticking text countdown
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (Widget child, Animation<double> animation) {
                      return ScaleTransition(
                        scale: CurvedAnimation(
                          parent: animation,
                          curve: Curves.elasticOut,
                        ),
                        child: FadeTransition(
                          opacity: animation,
                          child: child,
                        ),
                      );
                    },
                    child: Text(
                      '${widget.secondsLeft}',
                      key: ValueKey<int>(widget.secondsLeft),
                      style: GoogleFonts.exo2(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        height: 1,
                      ),
                    ),
                  ),
                ],
              ),
            );

            // Apply different micro-animations based on urgency
            if (danger) {
              return timerBody
                  .animate(
                    key: const ValueKey<String>('danger-animation'),
                    onPlay: (controller) => controller.repeat(reverse: true),
                  )
                  .scale(
                    begin: const Offset(1.0, 1.0),
                    end: const Offset(1.08, 1.08),
                    duration: 400.ms,
                    curve: Curves.easeInOut,
                  )
                  .shake(hz: 3, curve: Curves.easeInOut, duration: 400.ms);
            } else if (warning) {
              return timerBody
                  .animate(
                    key: const ValueKey<String>('warning-animation'),
                    onPlay: (controller) => controller.repeat(reverse: true),
                  )
                  .scale(
                    begin: const Offset(1.0, 1.0),
                    end: const Offset(1.04, 1.04),
                    duration: 800.ms,
                    curve: Curves.easeInOut,
                  );
            } else {
              return timerBody;
            }
          },
        );
      },
    );
  }
}
