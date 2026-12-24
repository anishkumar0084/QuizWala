import 'dart:async' show Timer;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_primary_button.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

Duration _timeLeftUntilLocalMidnight(DateTime now) {
  final DateTime end = DateTime(now.year, now.month, now.day).add(const Duration(days: 1));
  return end.difference(now);
}

/// HTML `.challenge-card` — bordered glass panel + reward chips + primary CTA.
/// Now ticks down every second showing HH:MM:SS format.
class DailyChallengeBanner extends StatefulWidget {
  const DailyChallengeBanner({
    super.key,
    this.onTap,
    required this.isAuthenticated,
    this.alreadyCompletedForToday,
  });

  final VoidCallback? onTap;

  /// When false, copy nudges sign-in; timer hidden.
  final bool isAuthenticated;

  /// From `GET /quiz/daily-challenge/status`. `null` = still load or guest / error.
  final bool? alreadyCompletedForToday;

  @override
  State<DailyChallengeBanner> createState() => _DailyChallengeBannerState();
}

class _DailyChallengeBannerState extends State<DailyChallengeBanner> {
  Timer? _timer;
  late Duration _untilMidnight;

  @override
  void initState() {
    super.initState();
    _calculateTimeLeft();
    _startTimer();
  }

  void _calculateTimeLeft() {
    _untilMidnight = _timeLeftUntilLocalMidnight(DateTime.now());
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (mounted) {
        setState(() {
          _calculateTimeLeft();
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatHhMmSs(Duration d) {
    if (d <= Duration.zero) {
      return '00:00:00';
    }
    final int totalSec = d.inSeconds;
    final int h = totalSec ~/ 3600;
    final int m = (totalSec % 3600) ~/ 60;
    final int s = totalSec % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final String clock = _formatHhMmSs(_untilMidnight);

    final bool doneToday = widget.alreadyCompletedForToday == true;
    final String subtitle = !widget.isAuthenticated
        ? l10n.dailySignInBody
        : doneToday
            ? l10n.dailyCompleteBody
            : l10n.dailyChallengeSubtitle;

    final Widget rewardRow = Wrap(
      spacing: 6,
      runSpacing: 6,
      children: <Widget>[
        _RewardChip(
          text: '🏆 +500 XP',
          border: QuizGalaxyTokens.gold.withValues(alpha: 0.3),
          fill: QuizGalaxyTokens.gold.withValues(alpha: 0.1),
          fg: QuizGalaxyTokens.gold,
        ),
        _RewardChip(
          text: '💎 +3 Gems',
          border: QuizGalaxyTokens.green.withValues(alpha: 0.3),
          fill: QuizGalaxyTokens.green.withValues(alpha: 0.1),
          fg: QuizGalaxyTokens.green,
        ),
        _RewardChip(
          text: '🔥 Streak boost',
          border: QuizGalaxyTokens.gold.withValues(alpha: 0.3),
          fill: QuizGalaxyTokens.gold.withValues(alpha: 0.1),
          fg: QuizGalaxyTokens.gold,
        ),
      ],
    );

    final Widget timerOrSpacer = widget.isAuthenticated
        ? Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  clock,
                  style: GoogleFonts.exo2(
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    color: QuizGalaxyTokens.cyan,
                  ),
                ),
                Text(
                  l10n.dailyChallengeTimeLeftLabel.toUpperCase(),
                  style: GoogleFonts.rajdhani(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                    color: QuizGalaxyTokens.textMuted,
                  ),
                ),
              ],
            ),
          )
        : const SizedBox(width: 8);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.gutterGalaxy,
        0,
        AppDimensions.gutterGalaxy,
        AppDimensions.gutterGalaxy,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Positioned(
              right: -15,
              top: -15,
              child: Text(
                '⚡',
                style: TextStyle(
                  fontSize: 100,
                  color: Colors.white.withValues(alpha: 0.05),
                ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[
                    QuizGalaxyTokens.purple.withValues(alpha: 0.22),
                    QuizGalaxyTokens.cyan.withValues(alpha: 0.12),
                  ],
                ),
                border: Border.all(
                  color: QuizGalaxyTokens.purple.withValues(alpha: 0.4),
                  width: 1.5,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                '🧪 ${l10n.dailyQuizTitle}',
                                style: GoogleFonts.exo2(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                subtitle,
                                style: GoogleFonts.rajdhani(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: QuizGalaxyTokens.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        timerOrSpacer,
                      ],
                    ),
                    const SizedBox(height: 12),
                    Opacity(opacity: doneToday ? 0.42 : 1, child: rewardRow),
                    const SizedBox(height: 12),
                    GalaxyPrimaryButton(
                      label: doneToday
                          ? l10n.dailyChallengeComeBackTomorrow.toUpperCase()
                          : '⚡ ${l10n.startQuiz.toUpperCase()}',
                      onPressed: doneToday ? null : widget.onTap,
                      enabled: !doneToday,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.05, end: 0, curve: Curves.easeOutCubic);
  }
}

class _RewardChip extends StatelessWidget {
  const _RewardChip({
    required this.text,
    required this.border,
    required this.fill,
    required this.fg,
  });

  final String text;
  final Color border;
  final Color fill;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border),
      ),
      child: Text(
        text,
        style: GoogleFonts.rajdhani(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }
}

