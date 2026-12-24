import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/theme/app_colors.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_shell_background.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/ads/ad_placement_policy.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/ad_banner_slot.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/battle/presentation/battle_live_notifier.dart';
import 'package:nebula_quiz_ai/features/home/presentation/state/home_state.dart';
import 'package:nebula_quiz_ai/features/home/presentation/home_notifier.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/category_card_widget.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/daily_challenge_banner.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/galaxy_section_label.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/home_action_card.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/home_galaxy_header.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/home_galaxy_lives_reward.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/home_galaxy_streak_strip.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/home_galaxy_teasers.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/home_play_tip_card.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/home_shimmer_loading.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/profile_completion_banner.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/remote_announcement_banner.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/telegram_community_banner.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_entity.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/widgets/practice_focus_section.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/core/widgets/common/qw_empty_widget.dart';
import 'package:nebula_quiz_ai/core/widgets/common/qw_error_widget.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool _dailyClaimBusy = false;

  static String _battleYourInitial(AuthState auth) {
    if (auth is! AuthAuthenticated) {
      return '?';
    }
    final String t = auth.user.name.trim();
    if (t.isEmpty) {
      return '?';
    }
    return t[0].toUpperCase();
  }

  Future<void> _onDailyRewardTap(BuildContext context) async {
    final AuthState auth = ref.read(authNotifierProvider);
    final AppLocalizations l10n = AppLocalizations.of(context);
    if (auth is! AuthAuthenticated) {
      context.push('/login');
      return;
    }
    if (_dailyClaimBusy) {
      return;
    }
    setState(() => _dailyClaimBusy = true);
    final result = await ref.read(claimDailyRewardUseCaseProvider).call();
    if (!mounted) {
      return;
    }
    setState(() => _dailyClaimBusy = false);

    result.fold(
      (failure) {
        final String msg = failure.code == '409'
            ? l10n.dailyRewardAlreadyClaimed
            : failure.message;
        showGalaxySnackBar(context, msg);
      },
      (profile) {
        unawaited(_finishDailyRewardClaim(profile));
      },
    );
  }

  /// Instant: auth streak/XP, home gems + claim button; then snackbar; background silent refresh.
  Future<void> _finishDailyRewardClaim(ProfileEntity profile) async {
    await ref.read(authNotifierProvider.notifier).applyServerUserStats(
          totalScore: profile.totalScore,
          streak: profile.streak,
        );
    ref.read(homeNotifierProvider.notifier).applyProfileSnapshotForInstantUi(profile);
    if (!mounted) {
      return;
    }
    showGalaxySnackBar(
      context,
      AppLocalizations.of(context).dailyRewardClaimedSnack(profile.gems),
    );
    unawaited(ref.read(homeNotifierProvider.notifier).loadCategories(silent: true));
    unawaited(ref.read(profileNotifierProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AuthState authState = ref.watch(authNotifierProvider);
    final HomeState state = ref.watch(homeNotifierProvider);
    final HomeNotifier homeNotifier = ref.read(homeNotifierProvider.notifier);
    final double bottomInset = MediaQuery.paddingOf(context).bottom + 20;

    return Scaffold(
      extendBody: true,
      body: GalaxyShellBackground(
        child: Builder(
          builder: (BuildContext context) {
            if (state is HomeLoading) {
              return const HomeShimmerLoading();
            }
            if (state is HomeError) {
              return QwErrorWidget(
                message: state.message,
                onRetry: () => homeNotifier.loadCategories(),
              );
            }
            if (state is HomeLoaded) {
              if (state.categories.isEmpty) {
                return QwEmptyWidget(message: l10n.noCategories, iconKind: GalaxyIconKind.book);
              }
              final int streakDays =
                  authState is AuthAuthenticated ? authState.user.streak : 0;
              final AdRuntimeConfig adCfg = ref.read(adRuntimeConfigProvider);
              final bool showMistakes =
                  authState is AuthAuthenticated && state.mistakeCount > 0;
              final bool showSkillGalaxy =
                  authState is AuthAuthenticated && state.practiceFocus.isNotEmpty;

              return ListenableBuilder(
                listenable: adCfg,
                builder: (BuildContext context, Widget? _) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () async {
                      await adCfg.refreshFromApi(ref.read(apiClientProvider));
                      ref.invalidate(battleOnlineCountProvider);
                      await homeNotifier.loadCategories();
                    },
                    child: LayoutBuilder(
                      builder: (BuildContext context, BoxConstraints constraints) {
                        final double width = constraints.maxWidth;
                        final int crossAxisCount = width >= 720 ? 3 : 2;
                        final double childAspectRatio = width >= 720 ? 0.95 : 0.92;

                        return ListView(
                          padding: EdgeInsets.fromLTRB(0, MediaQuery.paddingOf(context).top, 0, bottomInset),
                          children: <Widget>[
                            // —— Above the fold: identity, streaks & daily check-ins ——
                            const HomeGalaxyHeader(),
                            const RemoteAnnouncementBanner(),
                            HomeGalaxyStreakStrip(
                              streakDays: streakDays,
                              todayClaimed: authState is AuthAuthenticated && !state.dailyRewardCanClaim,
                            ),
                            const SizedBox(height: AppDimensions.paddingSm),
                            HomeGalaxyLivesReward(
                              showLoggedIn: authState is AuthAuthenticated,
                              livesFull:
                                  authState is AuthAuthenticated ? state.livesCurrent.clamp(0, state.livesMax) : 0,
                              livesMax: state.livesMax,
                              heartsSyncedFromServer: state.heartsSyncedFromServer,
                              nextHeartAt: state.livesNextRefillAt,
                              gemsBalance: state.gems,
                              canClaimDailyReward: state.dailyRewardCanClaim,
                              dailyRewardGems: state.dailyRewardGems,
                              claimInProgress: _dailyClaimBusy,
                              onClaimReward: () => _onDailyRewardTap(context),
                            ),
                            const SizedBox(height: AppDimensions.paddingMd),

                            // —— Primary Quick Play Modes ——
                            GalaxySectionLabel(
                              leadingEmoji: '⚡',
                              text: l10n.dailyChallenge,
                            ),
                            DailyChallengeBanner(
                              isAuthenticated: authState is AuthAuthenticated,
                              alreadyCompletedForToday: state.dailyChallengeAlreadyDone,
                              onTap: () {
                                HapticFeedback.lightImpact();
                                final AuthState auth = ref.read(authNotifierProvider);
                                if (auth is! AuthAuthenticated) {
                                  context.push('/login');
                                  return;
                                }
                                context.push('/home/daily-quiz');
                              },
                            ),
                            if (adCfg.battleEnabled) ...<Widget>[
                              const SizedBox(height: 8),
                              GalaxySectionLabel(
                                leadingEmoji: '⚔️',
                                text: l10n.homeGalaxyBattles,
                              ),
                              HomeGalaxyBattleTeaser(
                                onlineCountAsync: ref.watch(battleOnlineCountProvider),
                                yourInitial: _battleYourInitial(authState),
                                onBattleTap: () {
                                  HapticFeedback.mediumImpact();
                                  context.go('/home/battle');
                                },
                              ),
                            ],

                            const TelegramCommunityBanner(),

                            // —— Social & Competition Arena ——
                            const SizedBox(height: 8),
                            GalaxySectionLabel(
                              leadingEmoji: '🏆',
                              text: l10n.leaderboardTitle,
                            ),
                            HomeGalaxyMiniLeaderboard(
                              authState: authState,
                              topEntries: state.leaderboardTop,
                              suppressYouRow: state.leaderboardSuppressYouRow,
                            ),
                            const SizedBox(height: 8),
                            GalaxySectionLabel(
                              leadingEmoji: '🏅',
                              text: l10n.homeGalaxyAchievements,
                            ),
                            HomeGalaxyBadgeStrip(achievements: state.achievementsPreview),

                            // —— Personalized Focus & Mistakes Recovery ——
                            if (showMistakes) ...<Widget>[
                              const SizedBox(height: AppDimensions.paddingMd),
                              GalaxySectionLabel(
                                leadingEmoji: '🎯',
                                text: l10n.homeSectionImprove,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gutterGalaxy),
                                child: HomeActionCard(
                                  icon: Icons.auto_fix_high_outlined,
                                  accent: AppColors.secondary,
                                  title: l10n.mistakesPracticeTitle,
                                  subtitle: l10n.mistakesPracticeSubtitle(state.mistakeCount),
                                  onTap: () => context.push('/home/practice-mistakes'),
                                ),
                              ),
                            ],
                            if (showSkillGalaxy) ...<Widget>[
                              const SizedBox(height: AppDimensions.paddingMd),
                              GalaxySectionLabel(
                                leadingEmoji: '📊',
                                text: l10n.homeGalaxySkillProgress,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gutterGalaxy),
                                child: PracticeFocusSection(
                                  items: state.practiceFocus,
                                  showTapHint: false,
                                  itemLimit: 4,
                                  showSeeAllInProfile: true,
                                ),
                              ),
                            ],

                            // —— Learning Catalog (Deep Library) ——
                            const SizedBox(height: AppDimensions.paddingMd),
                            GalaxySectionLabel(
                              leadingEmoji: '📚',
                              text: l10n.categoriesTitle,
                            ),
                            const SizedBox(height: AppDimensions.paddingSm),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingMd),
                              child: GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: crossAxisCount,
                                  mainAxisSpacing: AppDimensions.paddingMd,
                                  crossAxisSpacing: AppDimensions.paddingMd,
                                  childAspectRatio: childAspectRatio,
                                ),
                                itemCount: state.categories.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return CategoryCardWidget(category: state.categories[index]);
                                },
                              ),
                            ),

                            // —— Footer & Nudges ——
                            const SizedBox(height: AppDimensions.paddingMd),
                            const ProfileCompletionBanner(),
                            const SizedBox(height: AppDimensions.paddingSm),
                            const HomePlayTipCard(dense: true),
                            const SizedBox(height: AppDimensions.paddingLg),
                            Divider(
                              height: 1,
                              thickness: 1,
                              color: Theme.of(context).dividerColor.withValues(alpha: 0.35),
                            ),
                            const AdBannerSlot(placement: AdPlacementPolicy.bannerHome),
                          ],
                        );
                      },
                    ),
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
