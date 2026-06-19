import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_glass_card.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// HTML `.streak-row` + `.days-row` (week strip; today highlighted).
class HomeGalaxyStreakStrip extends StatelessWidget {
  const HomeGalaxyStreakStrip({
    super.key,
    required this.streakDays,
    required this.todayClaimed,
  });

  final int streakDays;
  final bool todayClaimed;

  static const List<String> _labels = <String>['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final int todayIdx = DateTime.now().weekday - 1; // Mon = 0

    return GalaxyGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.exo2(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                    children: <InlineSpan>[
                      TextSpan(text: '${l10n.streakLabel} 🔥 '),
                      TextSpan(
                        text: l10n.homeGalaxyStreakDays(streakDays),
                        style: const TextStyle(color: QuizGalaxyTokens.gold),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: QuizGalaxyTokens.gold.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: QuizGalaxyTokens.gold.withValues(alpha: 0.4)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const GalaxyIcon(kind: GalaxyIconKind.fire, size: 11, color: QuizGalaxyTokens.gold),
                    const SizedBox(width: 4),
                    Text(
                      l10n.homeGalaxyStreakDays(streakDays),
                      style: GoogleFonts.exo2(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: QuizGalaxyTokens.gold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List<Widget>.generate(7, (int i) {
              final _DayState state = _stateForDay(
                dayIndex: i,
                todayIndex: todayIdx,
                streakDays: streakDays,
                todayClaimed: todayClaimed,
              );
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: _DayDot(label: _labels[i], state: state),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  /// Aligns checkmarks with [streakDays]: consecutive days ending today within this week,
  /// capped by the server streak count (not raw weekday positions).
  static _DayState _stateForDay({
    required int dayIndex,
    required int todayIndex,
    required int streakDays,
    required bool todayClaimed,
  }) {
    if (dayIndex > todayIndex) {
      return _DayState.future;
    }
    if (dayIndex == todayIndex) {
      return todayClaimed ? _DayState.done : _DayState.today;
    }
    if (streakDays <= 0) {
      return _DayState.muted;
    }
    final int startIdx = (todayClaimed
            ? todayIndex - streakDays + 1
            : todayIndex - streakDays)
        .clamp(0, 7);
    if (dayIndex >= startIdx && dayIndex < todayIndex) {
      return _DayState.done;
    }
    return _DayState.muted;
  }
}

enum _DayState { done, today, future, muted }

class _DayDot extends StatelessWidget {
  const _DayDot({required this.label, required this.state});

  final String label;
  final _DayState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          label,
          style: GoogleFonts.rajdhani(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: QuizGalaxyTokens.textMuted,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        _DayDotCircle(state: state),
      ],
    );
  }
}

class _DayDotCircle extends StatelessWidget {
  const _DayDotCircle({required this.state});

  final _DayState state;

  @override
  Widget build(BuildContext context) {
    Widget circle = AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: state == _DayState.done
            ? const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[QuizGalaxyTokens.gold, QuizGalaxyTokens.red],
              )
            : state == _DayState.today
                ? const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: <Color>[QuizGalaxyTokens.purple, QuizGalaxyTokens.cyan],
                  )
                : null,
        color: state == _DayState.future || state == _DayState.muted
            ? Colors.white.withValues(alpha: 0.06)
            : null,
        border: Border.all(
          color: state == _DayState.future || state == _DayState.muted
              ? Colors.white.withValues(alpha: 0.1)
              : Colors.transparent,
          width: 2,
        ),
        boxShadow: state == _DayState.today
            ? <BoxShadow>[
                BoxShadow(
                  color: QuizGalaxyTokens.purple.withValues(alpha: 0.55),
                  blurRadius: 12,
                ),
              ]
            : state == _DayState.done
                ? <BoxShadow>[
                    BoxShadow(
                      color: QuizGalaxyTokens.gold.withValues(alpha: 0.35),
                      blurRadius: 8,
                    ),
                  ]
                : null,
      ),
      child: state == _DayState.done
          ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
          : state == _DayState.today
              ? const GalaxyIcon(kind: GalaxyIconKind.bolt, size: 14, color: Colors.white)
              : const Text(
                  '○',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: QuizGalaxyTokens.textMuted,
                  ),
                ),
    );

    if (state == _DayState.today) {
      circle = circle
          .animate(onPlay: (AnimationController c) => c.repeat(reverse: true))
          .scale(
            begin: const Offset(1, 1),
            end: const Offset(1.1, 1.1),
            duration: 2000.ms,
            curve: Curves.easeInOut,
          )
          .boxShadow(
            begin: BoxShadow(color: QuizGalaxyTokens.purple.withValues(alpha: 0.55), blurRadius: 12),
            end: BoxShadow(color: QuizGalaxyTokens.purple.withValues(alpha: 0.95), blurRadius: 22),
            duration: 2000.ms,
            curve: Curves.easeInOut,
          );
    }

    return circle;
  }
}
