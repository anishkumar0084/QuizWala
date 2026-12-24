import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_entity.dart';
import 'package:nebula_quiz_ai/features/leaderboard/presentation/widgets/galaxy_leaderboard_helpers.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// HTML `.rl-row` — rank list row (used for entries with rank > 3).
class RankTileWidget extends ConsumerWidget {
  const RankTileWidget({
    super.key,
    required this.entry,
    this.userStreak,
  });

  final LeaderboardEntryEntity entry;
  final int? userStreak;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final bool me = entry.isCurrentUser;
    final AuthState auth = ref.watch(authNotifierProvider);
    final String displayName = me && auth is AuthAuthenticated ? auth.user.name : entry.name;
    final String? avatarUrl = me && auth is AuthAuthenticated ? auth.user.avatar : null;
    final bool hasAvatar = avatarUrl != null && avatarUrl.trim().startsWith('http');

    final String initials = galaxyInitials(displayName);
    final LinearGradient g = galaxyAvatarGradient(displayName);
    final int lv = galaxyLevelFromXp(entry.score);
    final Color nameColor = me ? QuizGalaxyTokens.cyan : QuizGalaxyTokens.textPrimary;
    final Color scoreColor = me ? QuizGalaxyTokens.cyan : QuizGalaxyTokens.gold;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: me ? QuizGalaxyTokens.cyan.withValues(alpha: 0.08) : Colors.white.withValues(alpha: 0.03),
            border: Border.all(
              color: me ? QuizGalaxyTokens.cyan.withValues(alpha: 0.4) : Colors.white.withValues(alpha: 0.07),
            ),
          ),
          child: Row(
            children: <Widget>[
              SizedBox(
                width: 24,
                child: Text(
                  '${entry.rank}',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.exo2(
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    color: QuizGalaxyTokens.textMuted,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 42,
                height: 42,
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
                ),
                child: hasAvatar
                    ? const SizedBox.shrink()
                    : Text(
                        initials,
                        style: GoogleFonts.exo2(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: QuizGalaxyTokens.textPrimary,
                        ),
                      ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Flexible(
                          child: Text(
                            me ? '$displayName ✨' : entry.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.exo2(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: nameColor,
                            ),
                          ),
                        ),
                        if (me) ...<Widget>[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
                            decoration: BoxDecoration(
                              color: QuizGalaxyTokens.cyan.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: QuizGalaxyTokens.cyan.withValues(alpha: 0.4)),
                            ),
                            child: Text(
                              l10n.leaderboardYouTag,
                              style: GoogleFonts.exo2(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: QuizGalaxyTokens.cyan,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 1),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        Text(
                          l10n.leaderboardLvShort(lv),
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: QuizGalaxyTokens.textMuted,
                          ),
                        ),
                        if (me && userStreak != null && userStreak! > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                            decoration: BoxDecoration(
                              color: QuizGalaxyTokens.gold.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: QuizGalaxyTokens.gold.withValues(alpha: 0.3)),
                            ),
                            child: Text(
                              l10n.leaderboardStreakDays(userStreak!),
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: QuizGalaxyTokens.gold,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    galaxyFormatScore(entry.score),
                    style: GoogleFonts.exo2(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: scoreColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.leaderboardMetaTodayPlaceholder,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: QuizGalaxyTokens.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
