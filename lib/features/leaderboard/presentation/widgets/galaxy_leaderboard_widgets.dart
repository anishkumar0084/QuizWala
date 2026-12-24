import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_entity.dart';
import 'package:nebula_quiz_ai/features/leaderboard/presentation/widgets/galaxy_leaderboard_helpers.dart';
import 'package:nebula_quiz_ai/features/leaderboard/presentation/widgets/rank_tile_widget.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// Full scrollable Rank screen body (HTML `screen-rank` layout).
class GalaxyLeaderboardBody extends StatelessWidget {
  const GalaxyLeaderboardBody({
    super.key,
    required this.entries,
    required this.filterIndex,
    required this.onFilterChanged,
    required this.streakForCurrentUser,
    required this.badgesForCurrentUser,
  });

  final List<LeaderboardEntryEntity> entries;
  final int filterIndex;
  final ValueChanged<int> onFilterChanged;
  final int streakForCurrentUser;
  final int badgesForCurrentUser;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final List<LeaderboardEntryEntity> sorted = List<LeaderboardEntryEntity>.from(entries)
      ..sort((LeaderboardEntryEntity a, LeaderboardEntryEntity b) => a.rank.compareTo(b.rank));
    final Iterable<LeaderboardEntryEntity> mine = sorted.where((LeaderboardEntryEntity e) => e.isCurrentUser);
    final LeaderboardEntryEntity? me = mine.isEmpty ? null : mine.first;
    final List<LeaderboardEntryEntity> top3 = sorted.take(3).toList();
    final LeaderboardEntryEntity? first = top3.isNotEmpty ? top3[0] : null;
    final LeaderboardEntryEntity? second = top3.length >= 2 ? top3[1] : null;
    final LeaderboardEntryEntity? third = top3.length >= 3 ? top3[2] : null;
    final List<LeaderboardEntryEntity> rest = sorted.where((LeaderboardEntryEntity e) => e.rank > 3).toList();

    /*
    final List<String> tabLabels = <String>[
      l10n.leaderboardTabGlobal,
      l10n.leaderboardTabFriends,
      l10n.leaderboardTabSchool,
      l10n.leaderboardTabWeekly,
      l10n.leaderboardTabMonthly,
    ];
    */

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    const Text('🏆', style: TextStyle(fontSize: 22)),
                    const SizedBox(width: 8),
                    Flexible(
                      child: ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (Rect bounds) => const LinearGradient(
                          colors: <Color>[QuizGalaxyTokens.gold, QuizGalaxyTokens.pink],
                        ).createShader(bounds),
                        child: Text(
                          l10n.leaderboardRankingsGradientWord,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.exo2(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: QuizGalaxyTokens.gold.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: QuizGalaxyTokens.gold.withValues(alpha: 0.4), width: 1.5),
                ),
                child: Text(
                  l10n.leaderboardSeasonChip,
                  style: GoogleFonts.exo2(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: QuizGalaxyTokens.gold,
                  ),
                ),
              ),
            ],
          ),
        ),
        /*
        const SizedBox(height: 4),
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            itemCount: tabLabels.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (BuildContext context, int i) {
              final bool active = i == filterIndex;
              return GestureDetector(
                onTap: () => onFilterChanged(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: active
                          ? QuizGalaxyTokens.purple.withValues(alpha: 0.6)
                          : QuizGalaxyTokens.glassBorder,
                      width: 1.5,
                    ),
                    gradient: active
                        ? const LinearGradient(
                            colors: <Color>[
                              Color(0x667C3AED),
                              Color(0x4D06B6D4),
                            ],
                          )
                        : null,
                    color: active ? null : QuizGalaxyTokens.glassFill,
                    boxShadow: active
                        ? <BoxShadow>[
                            BoxShadow(
                              color: QuizGalaxyTokens.purple.withValues(alpha: 0.3),
                              blurRadius: 15,
                            ),
                          ]
                        : null,
                  ),
                  child: Text(
                    '${_tabEmojis[i]} ${tabLabels[i]}',
                    maxLines: 1,
                    style: GoogleFonts.exo2(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      color: active ? QuizGalaxyTokens.textPrimary : QuizGalaxyTokens.textMuted,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        */
        if (me != null) ...<Widget>[
          const SizedBox(height: 8),
          _GalaxyMyRankCard(
            entry: me,
            streak: streakForCurrentUser,
            badges: badgesForCurrentUser,
            sorted: sorted,
          ),
        ],
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gutterGalaxy),
          child: _GalaxyPodium(first: first, second: second, third: third),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gutterGalaxy),
          child: Column(
            children: rest
                .map(
                  (LeaderboardEntryEntity e) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: RankTileWidget(
                      entry: e,
                      userStreak: streakForCurrentUser,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _GalaxyMyRankCard extends ConsumerWidget {
  const _GalaxyMyRankCard({
    required this.entry,
    required this.streak,
    required this.badges,
    required this.sorted,
  });

  final LeaderboardEntryEntity entry;
  final int streak;
  final int badges;
  final List<LeaderboardEntryEntity> sorted;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AuthState auth = ref.watch(authNotifierProvider);
    final String displayName = auth is AuthAuthenticated ? auth.user.name : entry.name;
    final String? avatarUrl = auth is AuthAuthenticated ? auth.user.avatar : null;
    final bool hasAvatar = avatarUrl != null && avatarUrl.trim().startsWith('http');

    final AppLocalizations l10n = AppLocalizations.of(context);
    final String initials = galaxyInitials(displayName);
    final LinearGradient avGrad = galaxyAvatarGradient(displayName);
    final int lv = galaxyLevelFromXp(entry.score);
    LeaderboardEntryEntity? above;
    if (entry.rank > 1) {
      for (final LeaderboardEntryEntity e in sorted) {
        if (e.rank == entry.rank - 1) {
          above = e;
          break;
        }
      }
    }
    final int gap = above != null ? (above.score - entry.score).clamp(0, 1 << 30) : 0;
    final double progress = above != null && above.score > 0
        ? (entry.score / above.score).clamp(0.0, 1.0)
        : (entry.rank <= 1 ? 1.0 : 0.35);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gutterGalaxy),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: <Color>[
                        QuizGalaxyTokens.purple.withValues(alpha: 0.25),
                        QuizGalaxyTokens.cyan.withValues(alpha: 0.15),
                      ],
                    ),
                    border: Border.all(color: QuizGalaxyTokens.purple.withValues(alpha: 0.5), width: 1.5),
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        SizedBox(
                          width: 58,
                          height: 58,
                          child: Stack(
                            clipBehavior: Clip.none,
                            alignment: Alignment.center,
                            children: <Widget>[
                              const Positioned(
                                top: -12,
                                child: Text(
                                  '👑',
                                  style: TextStyle(fontSize: 22),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              Positioned(
                                top: 0,
                                child: Container(
                                  width: 58,
                                  height: 58,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: hasAvatar ? null : avGrad,
                                    image: hasAvatar
                                        ? DecorationImage(
                                            image: CachedNetworkImageProvider(avatarUrl.trim()),
                                            fit: BoxFit.cover,
                                          )
                                        : null,
                                    border: Border.all(
                                      color: QuizGalaxyTokens.pink.withValues(alpha: 0.6),
                                      width: 2.5,
                                    ),
                                    boxShadow: <BoxShadow>[
                                      BoxShadow(
                                        color: QuizGalaxyTokens.purple.withValues(alpha: 0.5),
                                        blurRadius: 20,
                                      ),
                                    ],
                                  ),
                                  child: hasAvatar
                                      ? const SizedBox.shrink()
                                      : Text(
                                          initials,
                                          style: GoogleFonts.exo2(
                                            fontSize: 24,
                                            fontWeight: FontWeight.w900,
                                            color: Colors.white,
                                          ),
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                '$displayName ${l10n.leaderboardYouSuffix}',
                                style: GoogleFonts.exo2(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Wrap(
                                spacing: 5,
                                runSpacing: 4,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: <Widget>[
                                  Text(
                                    l10n.leaderboardRankPosGlobal(entry.rank),
                                    style: GoogleFonts.exo2(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: QuizGalaxyTokens.cyan,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: QuizGalaxyTokens.green.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: QuizGalaxyTokens.green.withValues(alpha: 0.4)),
                                    ),
                                    child: Text(
                                      l10n.leaderboardRankChangePlaceholder,
                                      style: GoogleFonts.exo2(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        color: QuizGalaxyTokens.green,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: <Widget>[
                        _PtsStat(
                          value: galaxyFormatScore(entry.score),
                          label: l10n.leaderboardStatTotalXp,
                          valueColor: QuizGalaxyTokens.gold,
                        ),
                        const SizedBox(width: 10),
                        _PtsStat(
                          value: 'LV.$lv',
                          label: l10n.leaderboardStatLevel,
                          valueColor: QuizGalaxyTokens.cyan,
                        ),
                        const SizedBox(width: 10),
                        _PtsStat(
                          value: '$streak',
                          label: l10n.leaderboardStatStreak,
                          valueColor: QuizGalaxyTokens.green,
                        ),
                        const SizedBox(width: 10),
                        _PtsStat(
                          value: '$badges',
                          label: l10n.leaderboardStatBadges,
                          valueColor: QuizGalaxyTokens.pink,
                        ),
                      ],
                    ),
                    if (above != null) ...<Widget>[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Expanded(
                                  child: Text(
                                    l10n.leaderboardNextRankLine(above.rank, _shortName(above.name)),
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: QuizGalaxyTokens.textMuted,
                                    ),
                                  ),
                                ),
                                Text(
                                  l10n.leaderboardXpToGo(galaxyFormatScore(gap)),
                                  style: GoogleFonts.exo2(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    color: QuizGalaxyTokens.gold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: SizedBox(
                                height: 8,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: <Widget>[
                                    Container(color: Colors.white.withValues(alpha: 0.08)),
                                    FractionallySizedBox(
                                      alignment: AlignmentDirectional.centerStart,
                                      widthFactor: progress,
                                      child: const DecoratedBox(
                                        decoration: BoxDecoration(gradient: AppGradients.heroMesh),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ] else if (entry.rank <= 1) ...<Widget>[
                      const SizedBox(height: 12),
                      Text(
                        l10n.leaderboardTopRankMessage,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.exo2(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: QuizGalaxyTokens.textMuted,
                        ),
                      ),
                    ],
                  ],
                ),
            ),
            Positioned(
              right: -10,
              top: -20,
              child: Text(
                '#${entry.rank}',
                style: GoogleFonts.exo2(
                  fontSize: 100,
                  fontWeight: FontWeight.w900,
                  color: QuizGalaxyTokens.purple.withValues(alpha: 0.08),
                  height: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _shortName(String name) {
    final List<String> p = name.trim().split(RegExp(r'\s+'));
    return p.isNotEmpty ? p.first : name;
  }
}

class _PtsStat extends StatelessWidget {
  const _PtsStat({
    required this.value,
    required this.label,
    required this.valueColor,
  });

  final String value;
  final String label;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        ),
        child: Column(
          children: <Widget>[
            Text(
              value,
              style: GoogleFonts.exo2(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: valueColor,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: QuizGalaxyTokens.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GalaxyPodium extends StatelessWidget {
  const _GalaxyPodium({
    required this.first,
    required this.second,
    required this.third,
  });

  final LeaderboardEntryEntity? first;
  final LeaderboardEntryEntity? second;
  final LeaderboardEntryEntity? third;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              l10n.leaderboardTop3Title,
              style: GoogleFonts.exo2(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
                color: QuizGalaxyTokens.textMuted,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: <Color>[
                      QuizGalaxyTokens.purple.withValues(alpha: 0.4),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Expanded(child: _PodiumSlot(place: 2, entry: second)),
            const SizedBox(width: 10),
            Expanded(child: _PodiumSlot(place: 1, entry: first)),
            const SizedBox(width: 10),
            Expanded(child: _PodiumSlot(place: 3, entry: third)),
          ],
        ),
      ],
    );
  }
}

class _PodiumSlot extends ConsumerWidget {
  const _PodiumSlot({required this.place, required this.entry});

  final int place;
  final LeaderboardEntryEntity? entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (entry == null) {
      return _PodiumPlaceholder(place: place);
    }
    final LeaderboardEntryEntity e = entry!;
    final bool me = e.isCurrentUser;
    final AuthState auth = ref.watch(authNotifierProvider);
    final String displayName = me && auth is AuthAuthenticated ? auth.user.name : e.name;
    final String? avatarUrl = me && auth is AuthAuthenticated ? auth.user.avatar : null;
    final bool hasAvatar = avatarUrl != null && avatarUrl.trim().startsWith('http');

    final String initials = galaxyInitials(displayName);
    final LinearGradient g = galaxyAvatarGradient(displayName);
    late final double avSize;
    late final double fontSize;
    late final double baseHeight;
    late final Color borderColor;
    late final List<Color> baseGrad;
    late final Color baseBorder;
    late final Color baseText;
    switch (place) {
      case 1:
        avSize = 68;
        fontSize = 26;
        baseHeight = 65;
        borderColor = QuizGalaxyTokens.gold;
        baseGrad = <Color>[
          QuizGalaxyTokens.gold.withValues(alpha: 0.3),
          QuizGalaxyTokens.gold.withValues(alpha: 0.1),
        ];
        baseBorder = QuizGalaxyTokens.gold.withValues(alpha: 0.4);
        baseText = QuizGalaxyTokens.gold;
      case 2:
        avSize = 56;
        fontSize = 22;
        baseHeight = 48;
        borderColor = const Color(0xFFC0C0C0);
        baseGrad = <Color>[
          const Color(0x33C0C0C0),
          const Color(0x0DC0C0C0),
        ];
        baseBorder = const Color(0x4DC0C0C0);
        baseText = const Color(0xFFC0C0C0);
      default:
        avSize = 50;
        fontSize = 18;
        baseHeight = 36;
        borderColor = const Color(0xFFCD7F32);
        baseGrad = <Color>[
          const Color(0x33CD7F32),
          const Color(0x0DCD7F32),
        ];
        baseBorder = const Color(0x4DCD7F32);
        baseText = const Color(0xFFCD7F32);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(
          height: place == 1 ? 88 : 72,
          child: Stack(
            alignment: Alignment.bottomCenter,
            clipBehavior: Clip.none,
            children: <Widget>[
              if (place == 1)
                const Positioned(
                  top: 0,
                  child: Text('👑', style: TextStyle(fontSize: 20)),
                ),
              Positioned(
                bottom: 0,
                child: Container(
                  width: avSize,
                  height: avSize,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: hasAvatar ? null : g,
                    image: hasAvatar
                        ? DecorationImage(
                            image: CachedNetworkImageProvider(avatarUrl.trim()),
                            fit: BoxFit.cover,
                          )
                        : null,
                    border: Border.all(color: borderColor, width: place == 1 ? 3 : 2),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: borderColor.withValues(alpha: place == 1 ? 0.6 : 0.35),
                        blurRadius: place == 1 ? 25 : 14,
                      ),
                    ],
                  ),
                  child: hasAvatar
                      ? const SizedBox.shrink()
                      : Text(
                          initials,
                          style: GoogleFonts.exo2(
                            fontSize: fontSize,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          displayName.split(RegExp(r'\s+')).first,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.exo2(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        Text(
          galaxyFormatScore(e.score),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: QuizGalaxyTokens.textMuted,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: baseHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: baseGrad,
            ),
            border: Border.all(color: baseBorder, width: 1.5),
          ),
          child: Text(
            '$place',
            style: GoogleFonts.exo2(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: baseText,
            ),
          ),
        ),
      ],
    );
  }
}

class _PodiumPlaceholder extends StatelessWidget {
  const _PodiumPlaceholder({required this.place});

  final int place;

  @override
  Widget build(BuildContext context) {
    late final double avSize;
    late final double baseHeight;
    late final Color borderColor;
    late final List<Color> baseGrad;
    late final Color baseBorder;
    late final Color baseText;
    switch (place) {
      case 1:
        avSize = 68;
        baseHeight = 65;
        borderColor = QuizGalaxyTokens.gold;
        baseGrad = <Color>[
          QuizGalaxyTokens.gold.withValues(alpha: 0.3),
          QuizGalaxyTokens.gold.withValues(alpha: 0.1),
        ];
        baseBorder = QuizGalaxyTokens.gold.withValues(alpha: 0.4);
        baseText = QuizGalaxyTokens.gold;
      case 2:
        avSize = 56;
        baseHeight = 48;
        borderColor = const Color(0xFFC0C0C0);
        baseGrad = <Color>[
          const Color(0x33C0C0C0),
          const Color(0x0DC0C0C0),
        ];
        baseBorder = const Color(0x4DC0C0C0);
        baseText = const Color(0xFFC0C0C0);
      default:
        avSize = 50;
        baseHeight = 36;
        borderColor = const Color(0xFFCD7F32);
        baseGrad = <Color>[
          const Color(0x33CD7F32),
          const Color(0x0DCD7F32),
        ];
        baseBorder = const Color(0x4DCD7F32);
        baseText = const Color(0xFFCD7F32);
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(
          height: place == 1 ? 88 : 72,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: <Widget>[
              Container(
                width: avSize,
                height: avSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.06),
                  border: Border.all(color: borderColor.withValues(alpha: 0.35), width: 2),
                ),
                child: Text(
                  '—',
                  style: GoogleFonts.exo2(
                    fontSize: place == 1 ? 22 : 18,
                    fontWeight: FontWeight.w900,
                    color: QuizGalaxyTokens.textMuted,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '—',
          style: GoogleFonts.exo2(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: QuizGalaxyTokens.textMuted,
          ),
        ),
        const SizedBox(height: 2),
        const Text(
          '—',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: QuizGalaxyTokens.textMuted,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: baseHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: baseGrad,
            ),
            border: Border.all(color: baseBorder, width: 1.5),
          ),
          child: Text(
            '$place',
            style: GoogleFonts.exo2(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: baseText,
            ),
          ),
        ),
      ],
    );
  }
}
