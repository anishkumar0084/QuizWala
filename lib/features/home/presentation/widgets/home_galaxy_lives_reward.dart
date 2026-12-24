import 'dart:async' show Timer;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_glass_card.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_hearts_row.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';

/// HTML `.dual-row` — lives + daily reward mini cards.
/// Enhanced with live countdown ticking for next heart refill in MM:SS format.
class HomeGalaxyLivesReward extends StatefulWidget {
  const HomeGalaxyLivesReward({
    super.key,
    required this.showLoggedIn,
    required this.livesFull,
    required this.livesMax,
    required this.heartsSyncedFromServer,
    this.nextHeartAt,
    required this.gemsBalance,
    required this.canClaimDailyReward,
    required this.dailyRewardGems,
    required this.claimInProgress,
    this.onClaimReward,
  });

  final bool showLoggedIn;
  final int livesFull;
  final int livesMax;
  final bool heartsSyncedFromServer;
  final DateTime? nextHeartAt;
  final int gemsBalance;
  final bool canClaimDailyReward;
  final int dailyRewardGems;
  final bool claimInProgress;
  final VoidCallback? onClaimReward;

  @override
  State<HomeGalaxyLivesReward> createState() => _HomeGalaxyLivesRewardState();
}

class _HomeGalaxyLivesRewardState extends State<HomeGalaxyLivesReward> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (mounted && widget.nextHeartAt != null) {
        setState(() {});
      }
    });
  }

  @override
  void didUpdateWidget(covariant HomeGalaxyLivesReward oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.nextHeartAt != widget.nextHeartAt) {
      _startTimer();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatMmSs(Duration d) {
    if (d <= Duration.zero) {
      return '00:00';
    }
    final int totalSec = d.inSeconds;
    final int m = totalSec ~/ 60;
    final int s = totalSec % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  String _refillLine(AppLocalizations l10n) {
    if (!widget.showLoggedIn) {
      return l10n.livesGuestHint;
    }
    if (!widget.heartsSyncedFromServer) {
      return l10n.homeLivesHonestNote;
    }
    final int cap = widget.livesMax.clamp(1, 12);
    final int full = widget.livesFull.clamp(0, cap);
    if (full >= cap) {
      return l10n.livesAllReady;
    }
    if (widget.nextHeartAt != null) {
      final Duration diff = widget.nextHeartAt!.difference(DateTime.now());
      if (diff.isNegative) {
        return l10n.livesRefillPending;
      }
      final String timeStr = _formatMmSs(diff);
      final String locale = Localizations.localeOf(context).languageCode;
      if (locale == 'hi') {
        return "अगला दिल $timeStr में";
      }
      return "$timeStr until next heart";
    }
    return l10n.livesRefillPending;
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final int cap = widget.livesMax.clamp(1, 8);
    final int full = widget.livesFull.clamp(0, cap);
    final String refillLine = _refillLine(l10n);
    final bool buttonActive =
        !widget.claimInProgress && widget.onClaimReward != null && (!widget.showLoggedIn || widget.canClaimDailyReward);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gutterGalaxy),
      child: Row(
        children: <Widget>[
          Expanded(
            child: GalaxyGlassCard(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.all(13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const GalaxyIcon(kind: GalaxyIconKind.heart, size: 12, color: QuizGalaxyTokens.red),
                      const SizedBox(width: 4),
                      Text(
                        l10n.livesLeftTitle,
                        style: GoogleFonts.rajdhani(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: QuizGalaxyTokens.textMuted,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  GalaxyHeartsRow(filled: full, max: cap),
                  const SizedBox(height: 5),
                  Text(
                    refillLine,
                    style: GoogleFonts.rajdhani(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: QuizGalaxyTokens.cyan,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GalaxyGlassCard(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.all(13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      const GalaxyIcon(kind: GalaxyIconKind.gift, size: 12, color: QuizGalaxyTokens.gold),
                      const SizedBox(width: 4),
                      Text(
                        l10n.dailyRewardTitle,
                        style: GoogleFonts.rajdhani(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: QuizGalaxyTokens.textMuted,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.showLoggedIn ? '${l10n.profileStatGems}: ${widget.gemsBalance}' : l10n.dailyRewardLoginToClaim,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.rajdhani(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: QuizGalaxyTokens.textMuted,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Center(
                    child: const GalaxyIcon(kind: GalaxyIconKind.gift, size: 32, color: QuizGalaxyTokens.gold)
                        .animate(onPlay: (AnimationController c) => c.repeat(reverse: true))
                        .moveY(begin: 0, end: -5, duration: 3000.ms, curve: Curves.easeInOut),
                  ),
                  const SizedBox(height: 4),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: !buttonActive
                          ? null
                          : () {
                              HapticFeedback.lightImpact();
                              widget.onClaimReward!();
                            },
                      borderRadius: BorderRadius.circular(30),
                      child: Ink(
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: buttonActive
                              ? const LinearGradient(
                                  colors: <Color>[QuizGalaxyTokens.gold, Color(0xFFF97316)],
                                )
                              : LinearGradient(
                                  colors: <Color>[
                                    QuizGalaxyTokens.gold.withValues(alpha: 0.35),
                                    const Color(0xFFF97316).withValues(alpha: 0.35),
                                  ],
                                ),
                          boxShadow: buttonActive
                              ? <BoxShadow>[
                                  BoxShadow(
                                    color: QuizGalaxyTokens.gold.withValues(alpha: 0.35),
                                    blurRadius: 12,
                                  ),
                                ]
                              : null,
                        ),
                        child: Center(
                          child: widget.claimInProgress
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: QuizGalaxyTokens.bg0,
                                  ),
                                )
                              : Text(
                                  !widget.showLoggedIn
                                      ? l10n.loginButton
                                      : widget.canClaimDailyReward
                                          ? '${l10n.claimNow} (+${widget.dailyRewardGems})'
                                          : l10n.dailyRewardComeBackTomorrow,
                                  style: GoogleFonts.exo2(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: buttonActive ? QuizGalaxyTokens.bg0 : QuizGalaxyTokens.textMuted,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
