// ignore_for_file: prefer_const_constructors — galaxy layout uses many themed gradients.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_colors.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_glass_card.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/auth/domain/entities/user_entity.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_achievement_entity.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

String _achievementEmoji(ProfileAchievement a) {
  switch (a.iconKey) {
    case 'bolt':
      return '⚡';
    case 'school':
      return '📚';
    case 'fire':
      return '🔥';
    case 'trophy':
      return '🏆';
    case 'diamond':
      return '💎';
    default:
      return '🏅';
  }
}

_BadgeStyle _styleForAchievement(ProfileAchievement a) {
  if (!a.unlocked) {
    return _BadgeStyle.locked;
  }
  if (a.progress >= a.target && a.target > 0) {
    return _BadgeStyle.gold;
  }
  return _BadgeStyle.unlocked;
}

/// HTML `.badge-scroll` — horizontal chips from `GET /profile/me/achievements`.
class HomeGalaxyBadgeStrip extends StatelessWidget {
  const HomeGalaxyBadgeStrip({super.key, required this.achievements});

  final List<ProfileAchievement> achievements;

  @override
  Widget build(BuildContext context) {
    if (achievements.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gutterGalaxy),
        child: GalaxyGlassCard(
          child: InkWell(
            onTap: () {
              HapticFeedback.lightImpact();
              context.push('/home/achievements');
            },
            borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
              child: Row(
                children: <Widget>[
                  Text('🏅', style: GoogleFonts.exo2(fontSize: 22)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      AppLocalizations.of(context).profileSettingsAchievements,
                      style: GoogleFonts.rajdhani(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: QuizGalaxyTokens.cyan.withValues(alpha: 0.9)),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      height: 92,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gutterGalaxy),
        scrollDirection: Axis.horizontal,
        itemCount: achievements.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (BuildContext context, int i) {
          final ProfileAchievement a = achievements[i];
          final _BadgeStyle style = _styleForAchievement(a);
          final String emoji = _achievementEmoji(a);
          return InkWell(
            onTap: () {
              HapticFeedback.lightImpact();
              context.push('/home/achievements');
            },
            borderRadius: BorderRadius.circular(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: style == _BadgeStyle.gold
                        ? LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: <Color>[
                              QuizGalaxyTokens.gold.withValues(alpha: 0.3),
                              QuizGalaxyTokens.red.withValues(alpha: 0.2),
                            ],
                          )
                        : style == _BadgeStyle.unlocked
                            ? LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: <Color>[
                                  QuizGalaxyTokens.purple.withValues(alpha: 0.3),
                                  QuizGalaxyTokens.cyan.withValues(alpha: 0.2),
                                ],
                              )
                            : null,
                    color: style == _BadgeStyle.locked ? Colors.white.withValues(alpha: 0.04) : null,
                    border: Border.all(
                      color: style == _BadgeStyle.locked
                          ? Colors.white.withValues(alpha: 0.1)
                          : style == _BadgeStyle.gold
                              ? QuizGalaxyTokens.gold.withValues(alpha: 0.6)
                              : QuizGalaxyTokens.purple.withValues(alpha: 0.6),
                      width: 2,
                    ),
                    boxShadow: style != _BadgeStyle.locked
                        ? <BoxShadow>[
                            BoxShadow(
                              color: (style == _BadgeStyle.gold ? QuizGalaxyTokens.gold : QuizGalaxyTokens.purple)
                                  .withValues(alpha: 0.25),
                              blurRadius: 12,
                            ),
                          ]
                        : null,
                  ),
                  child: Text(
                    emoji,
                    style: TextStyle(
                      fontSize: 24,
                      color: style == _BadgeStyle.locked ? Colors.white.withValues(alpha: 0.35) : null,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                SizedBox(
                  width: 72,
                  child: Text(
                    a.title.isNotEmpty ? a.title : AppLocalizations.of(context).achievementsTitle,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.rajdhani(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: QuizGalaxyTokens.textMuted,
                      height: 1.25,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

enum _BadgeStyle { gold, unlocked, locked }

/// HTML `.battle-card` — online count from `GET /battle/stats` ([battleOnlineCountProvider]).
class HomeGalaxyBattleTeaser extends StatelessWidget {
  const HomeGalaxyBattleTeaser({
    super.key,
    required this.onlineCountAsync,
    required this.yourInitial,
    this.onBattleTap,
  });

  final AsyncValue<int> onlineCountAsync;
  final String yourInitial;
  final VoidCallback? onBattleTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gutterGalaxy),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              QuizGalaxyTokens.pink.withValues(alpha: 0.12),
              QuizGalaxyTokens.purple.withValues(alpha: 0.1),
            ],
          ),
          border: Border.all(color: QuizGalaxyTokens.pink.withValues(alpha: 0.3), width: 1.5),
        ),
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
                        '⚔️ ${l10n.battleArenaTitle}',
                        style: GoogleFonts.exo2(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.battleArenaSubtitle,
                        style: GoogleFonts.rajdhani(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: QuizGalaxyTokens.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: _BattleOnlineChip(asyncCount: onlineCountAsync),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: <Widget>[
                Expanded(
                  child: _Fighter(
                    name: l10n.youLabel,
                    initial: yourInitial,
                    blue: true,
                  ),
                ),
                Column(
                  children: <Widget>[
                    Text(
                      '⚡',
                      style: TextStyle(
                        fontSize: 30,
                        shadows: <Shadow>[
                          Shadow(color: QuizGalaxyTokens.gold.withValues(alpha: 0.6), blurRadius: 10),
                        ],
                      ),
                    ),
                    Text(
                      'VS',
                      style: GoogleFonts.exo2(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: QuizGalaxyTokens.textMuted,
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: _Fighter(
                    name: l10n.liveBattleOpponent,
                    initial: '?',
                    blue: false,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onBattleTap == null
                    ? null
                    : () {
                        HapticFeedback.mediumImpact();
                        onBattleTap!();
                      },
                borderRadius: BorderRadius.circular(40),
                child: Ink(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    gradient: const LinearGradient(
                      colors: <Color>[Color(0xFF9D174D), QuizGalaxyTokens.pink, Color(0xFFF43F5E)],
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: QuizGalaxyTokens.pink.withValues(alpha: 0.35),
                        blurRadius: 18,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      l10n.battleFindMatch,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.exo2(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BattleOnlineChip extends StatelessWidget {
  const _BattleOnlineChip({required this.asyncCount});

  final AsyncValue<int> asyncCount;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return asyncCount.when(
      loading: () => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.25),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
        ),
        child: SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: QuizGalaxyTokens.cyan.withValues(alpha: 0.85),
          ),
        ),
      ),
      error: (_, __) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: QuizGalaxyTokens.textDim.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: QuizGalaxyTokens.glassBorder),
        ),
        child: Text(
          'LIVE',
          style: GoogleFonts.exo2(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: QuizGalaxyTokens.textMuted,
          ),
        ),
      ),
      data: (int count) {
        final bool hot = count > 0;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: hot ? AppColors.error.withValues(alpha: 0.18) : Colors.black.withValues(alpha: 0.28),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: hot ? AppColors.error.withValues(alpha: 0.55) : QuizGalaxyTokens.cyan.withValues(alpha: 0.35),
            ),
          ),
          child: Text(
            l10n.battleOnlinePulse(count),
            textAlign: TextAlign.end,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.rajdhani(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: hot ? AppColors.error : QuizGalaxyTokens.cyan,
              height: 1.15,
            ),
          ),
        );
      },
    );
  }
}

class _Fighter extends StatelessWidget {
  const _Fighter({required this.name, required this.initial, required this.blue});

  final String name;
  final String initial;
  final bool blue;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          width: 58,
          height: 58,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: blue
                  ? const <Color>[Color(0xFF1D4ED8), Color(0xFF3B82F6)]
                  : const <Color>[Color(0xFF9D174D), QuizGalaxyTokens.pink],
            ),
            border: Border.all(
              color: (blue ? const Color(0xFF3B82F6) : QuizGalaxyTokens.pink).withValues(alpha: 0.5),
              width: 2,
            ),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: (blue ? const Color(0xFF3B82F6) : QuizGalaxyTokens.pink).withValues(alpha: 0.35),
                blurRadius: 12,
              ),
            ],
          ),
          child: Text(
            initial,
            style: GoogleFonts.exo2(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white),
          ),
        ),
        const SizedBox(height: 5),
        Text(name, style: GoogleFonts.exo2(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.white)),
      ],
    );
  }
}

List<Color> _avatarGradientForName(String name) {
  const List<List<Color>> palette = <List<Color>>[
    <Color>[Color(0xFFD97706), QuizGalaxyTokens.gold],
    <Color>[Color(0xFF9D174D), QuizGalaxyTokens.pink],
    <Color>[Color(0xFF1D4ED8), Color(0xFF3B82F6)],
    <Color>[QuizGalaxyTokens.purple, QuizGalaxyTokens.cyan],
    <Color>[Color(0xFF047857), Color(0xFF34D399)],
  ];
  final int h = name.isEmpty ? 0 : name.hashCode.abs();
  return palette[h % palette.length];
}

String _medalForIndex(int previewIndex) {
  switch (previewIndex) {
    case 0:
      return '🥇';
    case 1:
      return '🥈';
    default:
      return '🥉';
  }
}

/// HTML `.lb-card` — mini leaderboard preview (`GET /leaderboard?goal=`).
class HomeGalaxyMiniLeaderboard extends StatelessWidget {
  const HomeGalaxyMiniLeaderboard({
    super.key,
    required this.authState,
    required this.topEntries,
    this.suppressYouRow = false,
  });

  final AuthState authState;
  final List<LeaderboardEntryEntity> topEntries;

  /// When the preview already includes `isCurrentUser`, skip the duplicated YOU band.
  final bool suppressYouRow;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final NumberFormat pts = NumberFormat.decimalPattern();
    final UserEntity? user = switch (authState) {
      AuthAuthenticated(:final user) => user,
      _ => null,
    };
    final String youInitial = user != null ? _firstChar(user.name) : '?';
    final String youName = user != null ? _firstName(user.name) : '';

    return GalaxyGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '🏆 Top players',
                style: GoogleFonts.exo2(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              TextButton(
                onPressed: () {
                  HapticFeedback.lightImpact();
                  context.push('/home/leaderboard');
                },
                child: Text(
                  '${l10n.leaderboardTitle} →',
                  style: GoogleFonts.rajdhani(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: QuizGalaxyTokens.cyan,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (topEntries.isEmpty && user == null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                l10n.leaderboardHomeGuestHint,
                style: GoogleFonts.rajdhani(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: QuizGalaxyTokens.textMuted,
                ),
              ),
            ),
          if (topEntries.isEmpty && user != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                l10n.leaderboardHomeEmpty,
                style: GoogleFonts.rajdhani(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: QuizGalaxyTokens.textMuted,
                ),
              ),
            ),
          for (int i = 0; i < topEntries.length; i++)
            _LbRow(
              medal: _medalForIndex(i),
              initial: _firstChar(topEntries[i].name),
              name: topEntries[i].name,
              meta: '#${topEntries[i].rank}',
              pts: pts.format(topEntries[i].score),
              highlight: false,
              avatarColors: _avatarGradientForName(topEntries[i].name),
            ),
          if (user != null && !suppressYouRow)
            _LbRow(
              medal: 'YOU',
              initial: youInitial,
              name: '$youName ✨',
              meta: '⭐ ${user.streak}-day streak',
              pts: pts.format(user.totalScore),
              highlight: true,
              avatarColors: const <Color>[QuizGalaxyTokens.purple, QuizGalaxyTokens.pink],
            ),
        ],
      ),
    );
  }
}

String _firstChar(String name) {
  final String t = name.trim();
  if (t.isEmpty) {
    return '?';
  }
  return t[0].toUpperCase();
}

String _firstName(String fullName) {
  final String t = fullName.trim();
  if (t.isEmpty) {
    return '';
  }
  return t.split(RegExp(r'\s+')).first;
}

class _LbRow extends StatelessWidget {
  const _LbRow({
    required this.medal,
    required this.initial,
    required this.name,
    required this.meta,
    required this.pts,
    required this.highlight,
    required this.avatarColors,
  });

  final String medal;
  final String initial;
  final String name;
  final String meta;
  final String pts;
  final bool highlight;
  final List<Color> avatarColors;

  @override
  Widget build(BuildContext context) {
    final Color accent = highlight ? QuizGalaxyTokens.cyan : Colors.white;
    final bool emojiMedal = medal == '🥇' || medal == '🥈' || medal == '🥉';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 28,
            child: emojiMedal
                ? Text(medal, style: const TextStyle(fontSize: 18))
                : Text(
                    medal,
                    style: GoogleFonts.exo2(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: accent,
                    ),
                  ),
          ),
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: avatarColors,
              ),
            ),
            child: Text(
              initial,
              style: GoogleFonts.exo2(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.white),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  name,
                  style: GoogleFonts.exo2(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
                Text(
                  meta,
                  style: GoogleFonts.rajdhani(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: QuizGalaxyTokens.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Text(
            pts,
            style: GoogleFonts.exo2(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: accent,
            ),
          ),
        ],
      ),
    );
  }
}
