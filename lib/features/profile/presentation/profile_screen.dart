import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_hearts_row.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_shell_background.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/galaxy_section_label.dart';
import 'package:nebula_quiz_ai/features/leaderboard/presentation/widgets/galaxy_leaderboard_helpers.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_entity.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/target_exam_options.dart';
import 'package:nebula_quiz_ai/core/config/study_goal.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/state/profile_state.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/widgets/achievement_tile_widget.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/widgets/galaxy_profile_activity_card.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/widgets/galaxy_profile_mastery_grid.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/widgets/profile_shimmer_loading.dart';
import 'package:nebula_quiz_ai/app/theme/app_colors.dart';
import 'package:nebula_quiz_ai/core/ads/ad_placement_policy.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/ad_banner_slot.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/core/widgets/common/qw_error_widget.dart';
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _ringController;

  @override
  void initState() {
    super.initState();
    _ringController = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  }

  @override
  void dispose() {
    _ringController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ProfileState state = ref.watch(profileNotifierProvider);
    final ProfileNotifier profileNotifier = ref.read(profileNotifierProvider.notifier);
    return Scaffold(
      body: GalaxyShellBackground(
        child: SafeArea(
          bottom: false,
          child: Builder(
            builder: (BuildContext context) {
              if (state is ProfileLoading) {
                return const ProfileShimmerLoading();
              }
              if (state is ProfileError) {
                return QwErrorWidget(
                  message: state.message,
                  onRetry: () => profileNotifier.load(),
                );
              }
              if (state is ProfileInitial) {
                return const ProfileShimmerLoading();
              }
              if (state is ProfileLoaded) {
                final ProfileEntity p = state.profile;
                final int level = galaxyLevelFromXp(p.totalScore);
                // CustomScrollView avoids Column+Expanded layout bugs under nested navigators.
                return RefreshIndicator(
                  color: AppColors.primary,
                  onRefresh: () async {
                    final bool ok = await profileNotifier.load(silent: true);
                    if (!context.mounted) {
                      return;
                    }
                    if (!ok) {
                      showGalaxySnackBar(context, l10n.errorGeneric);
                    }
                  },
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: <Widget>[
                    if (state.saving)
                      const SliverToBoxAdapter(
                        child: LinearProgressIndicator(minHeight: 2),
                      ),
                    SliverToBoxAdapter(
                      child: _GalaxyProfileHero(
                        profile: p,
                        level: level,
                        ringController: _ringController,
                        onEditName: state.saving ? null : () => _showProfileEditNameDialog(context, ref, p),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: _ProfStatTile(
                                value: galaxyFormatScore(p.totalScore),
                                label: l10n.leaderboardStatTotalXp,
                                valueColor: QuizGalaxyTokens.gold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _ProfStatTile(
                                value: '${p.gamesPlayed}',
                                label: l10n.profileStatQuizzes,
                                valueColor: QuizGalaxyTokens.green,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _ProfStatTile(
                                value: '${p.gems}',
                                label: l10n.profileStatGems,
                                valueColor: QuizGalaxyTokens.pink,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _ProfStatTile(
                                value: state.leaderboardRank != null && state.leaderboardTotalPlayers != null
                                    ? '#${state.leaderboardRank}/${state.leaderboardTotalPlayers}'
                                    : l10n.profileRankUnranked,
                                label: l10n.profileStatGlobalRank,
                                valueColor: QuizGalaxyTokens.cyan,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
                        child: _ProfileHeartsStrip(profile: p),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: GalaxySectionLabel(
                        leadingEmoji: '🏆',
                        text: l10n.achievementsTitle,
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gutterGalaxy),
                        child: GalaxyAchievementTiles(items: state.achievements),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: GalaxySectionLabel(
                        leadingEmoji: '⚡',
                        text: l10n.profileSectionActivity,
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: GalaxyProfileActivityCard(sessions: state.recentQuizHistory),
                    ),
                    SliverToBoxAdapter(
                      child: GalaxySectionLabel(
                        leadingEmoji: '📊',
                        text: l10n.profileSectionSubjectMastery,
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: GalaxyProfileMasteryGrid(
                        items: state.weakCategories,
                        onSeeFullReport: () => context.push('/home/stats'),
                      ),
                    ),

                    const SliverToBoxAdapter(
                      child: AdBannerSlot(placement: AdPlacementPolicy.bannerProfile),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  ],
                ),
                );
              }
              return const ProfileShimmerLoading();
            },
          ),
        ),
      ),
    );
  }
}

class _GalaxyProfileHero extends ConsumerWidget {
  const _GalaxyProfileHero({
    required this.profile,
    required this.level,
    required this.ringController,
    required this.onEditName,
  });

  final ProfileEntity profile;
  final int level;
  final AnimationController ringController;
  final VoidCallback? onEditName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final String initials = galaxyInitials(profile.name);
    final String handle = galaxyHandleFromEmail(profile.email);
    final bool hasAvatar = profile.avatarUrl != null && profile.avatarUrl!.trim().startsWith('http');
    final String joinedLabel = profile.memberSince != null
        ? DateFormat.yMMMd(Localizations.maybeLocaleOf(context)?.toLanguageTag() ?? 'en')
            .format(profile.memberSince!.toLocal())
        : l10n.profileJoinedUnknown;
    return Stack(
      children: <Widget>[
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: <Color>[
                QuizGalaxyTokens.purple.withValues(alpha: 0.25),
                Colors.transparent,
              ],
            ),
          ),
          child: Column(
            children: <Widget>[
              const SizedBox(height: 24),
              SizedBox(
                width: 98,
                height: 98,
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: <Widget>[
                    RotationTransition(
                      turns: ringController,
                      child: Container(
                        width: 98,
                        height: 98,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: SweepGradient(
                            colors: <Color>[
                              QuizGalaxyTokens.purple,
                              QuizGalaxyTokens.pink,
                              QuizGalaxyTokens.cyan,
                              QuizGalaxyTokens.purple,
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(2.5),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: QuizGalaxyTokens.bg0.withValues(alpha: 0.94),
                            ),
                            child: const SizedBox.expand(),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 88,
                      height: 88,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: hasAvatar ? null : galaxyAvatarGradient(profile.name),
                        border: Border.all(
                          color: QuizGalaxyTokens.pink.withValues(alpha: 0.7),
                          width: 3,
                        ),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: QuizGalaxyTokens.purple.withValues(alpha: 0.6),
                            blurRadius: 30,
                          ),
                        ],
                        image: hasAvatar
                            ? DecorationImage(
                                image: CachedNetworkImageProvider(profile.avatarUrl!.trim()),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: hasAvatar
                          ? const SizedBox.shrink()
                          : Text(
                              initials,
                              style: GoogleFonts.exo2(
                                fontSize: 36,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: onEditName,
                          customBorder: const CircleBorder(),
                          child: Ink(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppGradients.heroMesh,
                              border: Border.all(color: QuizGalaxyTokens.bg0, width: 2),
                            ),
                            child: const Center(
                              child: Text('✏️', style: TextStyle(fontSize: 13)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Flexible(
                      child: Text(
                        profile.name,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.exo2(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: QuizGalaxyTokens.textPrimary,
                        ),
                      ),
                    ),
                    if (profile.isPremium) ...<Widget>[
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.verified_rounded,
                        color: QuizGalaxyTokens.cyan,
                        size: 20,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 2),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  l10n.profileHandleJoined(handle, joinedLabel),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: QuizGalaxyTokens.textMuted,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  _ProfTag(
                    text: l10n.profileTagLevel(level),
                    bg: QuizGalaxyTokens.purple.withValues(alpha: 0.2),
                    border: QuizGalaxyTokens.purple.withValues(alpha: 0.5),
                    fg: QuizGalaxyTokens.purpleLight,
                  ),
                  _ProfTag(
                    text: l10n.profileTagStreak(profile.streak),
                    bg: QuizGalaxyTokens.gold.withValues(alpha: 0.15),
                    border: QuizGalaxyTokens.gold.withValues(alpha: 0.4),
                    fg: QuizGalaxyTokens.gold,
                  ),
                   _ProfTag(
                    text: () {
                      final AdRuntimeConfig cfg = ref.watch(adRuntimeConfigProvider);
                      final List<StudyGoal> studyGoals = cfg.studyGoals;
                      return targetExamLabel(l10n, profile.targetExam, studyGoals);
                    }(),
                    bg: QuizGalaxyTokens.cyan.withValues(alpha: 0.15),
                    border: QuizGalaxyTokens.cyan.withValues(alpha: 0.4),
                    fg: QuizGalaxyTokens.cyan,
                  ),
                ],
              ),
              TextButton(
                onPressed: () => context.push('/home/edit-profile'),
                child: Text(
                  l10n.editProfileTitle,
                  style: const TextStyle(
                    color: QuizGalaxyTokens.cyan,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.underline,
                    decorationColor: QuizGalaxyTokens.cyan,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                height: 1,
                margin: const EdgeInsets.symmetric(horizontal: 0),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: <Color>[
                      Colors.transparent,
                      QuizGalaxyTokens.purple.withValues(alpha: 0.4),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 10,
          right: 12,
          child: IconButton(
            icon: const Icon(
              Icons.settings_outlined,
              color: QuizGalaxyTokens.textPrimary,
              size: AppDimensions.iconMd,
            ),
            onPressed: () => context.push('/home/settings'),
            tooltip: l10n.profileSectionSettingsGalaxy,
          ),
        ),
      ],
    );
  }
}

class _ProfTag extends StatelessWidget {
  const _ProfTag({
    required this.text,
    required this.bg,
    required this.border,
    required this.fg,
  });

  final String text;
  final Color bg;
  final Color border;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }
}

/// Server-backed hearts from `GET /profile/me` → `lives`.
class _ProfileHeartsStrip extends StatelessWidget {
  const _ProfileHeartsStrip({required this.profile});

  final ProfileEntity profile;

  String _subtitle(AppLocalizations l10n) {
    final int cap = profile.livesMax.clamp(1, 12);
    final int full = profile.livesCurrent.clamp(0, cap);
    if (full >= cap) {
      return l10n.livesAllReady;
    }
    final DateTime? next = profile.livesNextRefillAt;
    if (next != null) {
      final Duration diff = next.difference(DateTime.now());
      final int minutes = diff.isNegative ? 1 : diff.inMinutes.clamp(1, 24 * 60);
      return l10n.livesNextHeartInMinutes(minutes);
    }
    return l10n.livesRefillPending;
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final int cap = profile.livesMax.clamp(1, 8);
    final int full = profile.livesCurrent.clamp(0, cap);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: QuizGalaxyTokens.glassFill,
        border: Border.all(color: QuizGalaxyTokens.glassBorder),
      ),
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
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: QuizGalaxyTokens.textMuted,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          GalaxyHeartsRow(filled: full, max: cap),
          const SizedBox(height: 6),
          Text(
            _subtitle(l10n),
            style: GoogleFonts.rajdhani(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: QuizGalaxyTokens.cyan,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfStatTile extends StatelessWidget {
  const _ProfStatTile({
    required this.value,
    required this.label,
    required this.valueColor,
  });

  final String value;
  final String label;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: QuizGalaxyTokens.glassFill,
        border: Border.all(color: QuizGalaxyTokens.glassBorder),
      ),
      child: Column(
        children: <Widget>[
          Text(
            value,
            textAlign: TextAlign.center,
            style: GoogleFonts.exo2(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: QuizGalaxyTokens.textMuted,
              height: 1.15,
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _showProfileEditNameDialog(BuildContext context, WidgetRef ref, ProfileEntity profile) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  final TextEditingController controller = TextEditingController(text: profile.name);
  final String? submitted = await showDialog<String>(
    context: context,
    builder: (BuildContext ctx) {
      return AlertDialog(
        title: Text(l10n.profileEditNameTitle),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 80,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            labelText: l10n.nameLabel,
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(controller.text.trim()),
            child: Text(l10n.profileSaveName),
          ),
        ],
      );
    },
  );
  controller.dispose();
  if (!context.mounted || submitted == null) {
    return;
  }
  if (submitted.isEmpty) {
    return;
  }
  if (submitted.length < 2) {
    showGalaxySnackBar(context, l10n.validationProfileNameLength);
    return;
  }
  final bool ok = await ref.read(profileNotifierProvider.notifier).updateDisplayName(submitted);
  if (context.mounted && ok) {
    showGalaxySnackBar(context, l10n.profileNameUpdated);
  }
}
