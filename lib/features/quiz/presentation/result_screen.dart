import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_colors.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/app_rating/rate_app_dialog.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/ads/ad_placement_policy.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/rewarded_ad_flow.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/rewarded_ad_service.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/state/profile_state.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/quiz_result_args.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/quiz_review_item.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/widgets/explanation_bottom_sheet.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:share_plus/share_plus.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/telegram_community_banner.dart';
import 'package:nebula_quiz_ai/core/widgets/common/qw_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ResultScreen extends ConsumerStatefulWidget {
  const ResultScreen({super.key});

  @override
  ConsumerState<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends ConsumerState<ResultScreen> {
  bool _pendingInterstitial = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _afterFirstFrame());
  }

  Future<void> _afterFirstFrame() async {
    final Object? routeExtra = GoRouterState.of(context).extra;
    final QuizResultArgs? ra = routeExtra is QuizResultArgs ? routeExtra : null;
    if (ra != null && ra.totalQuestions > 0 && ra.correctCount == ra.totalQuestions) {
      HapticFeedback.mediumImpact();
    }
    final SharedPreferences prefs = ref.read(sharedPreferencesProvider);
    final int n = (prefs.getInt(StorageKeys.quizCompletionsForInterstitial) ?? 0) + 1;
    await prefs.setInt(StorageKeys.quizCompletionsForInterstitial, n);
    final AdRuntimeConfig adCfg = ref.read(adRuntimeConfigProvider);
    final ProfileState profileState = ref.read(profileNotifierProvider);
    final bool isPremium = profileState is ProfileLoaded && profileState.profile.isPremium;
    final bool wantInterstitial = !isPremium && adCfg.interstitialAdsEnabled &&
        adCfg.interstitialUnitId.isNotEmpty &&
        n % adCfg.interstitialEveryNQuizzes == 0;
    if (wantInterstitial) {
      if (mounted) {
        setState(() => _pendingInterstitial = true);
      }
      await ref.read(interstitialAdServiceProvider).preload();
    }
    final RewardedAdService ads = ref.read(rewardedAdServiceProvider);
    if (adCfg.adsEnabled && adCfg.rewardedUnitId.isNotEmpty) {
      await ads.preload();
    }

    if (ra != null &&
        ra.friendResult == null &&
        !wantInterstitial &&
        ref.read(appRatingServiceProvider).shouldPromptAfterQuiz(
              correctCount: ra.correctCount,
              totalQuestions: ra.totalQuestions,
              completionCount: n,
            )) {
      await ref.read(appRatingServiceProvider).markPromptShown();
      if (mounted) {
        await Future<void>.delayed(const Duration(milliseconds: 1500));
        if (mounted) {
          await showRateAppDialog(context, ref: ref);
        }
      }
    }
  }

  Future<void> _goHome(BuildContext context) async {
    if (_pendingInterstitial) {
      await ref.read(interstitialAdServiceProvider).showIfReady(
        onDisplayed: () => unawaited(
          ref.read(analyticsServiceProvider).logInterstitialShown(
            placement: AdPlacementPolicy.interstitialQuizResultExit,
          ),
        ),
      );
      if (mounted) {
        setState(() => _pendingInterstitial = false);
      }
    }
    if (context.mounted) {
      context.go('/home');
    }
  }

  static String _badgeMessage(AppLocalizations l10n, int correct, int total) {
    if (total <= 0) {
      return l10n.resultBadgeKeepGoing;
    }
    final double r = correct / total;
    if (r >= 1) {
      return l10n.resultBadgePerfect;
    }
    if (r >= 0.7) {
      return l10n.resultBadgeGreat;
    }
    if (r >= 0.4) {
      return l10n.resultBadgeGood;
    }
    return l10n.resultBadgeKeepGoing;
  }

  Future<void> _onRewardedTap(AppLocalizations l10n) async {
    await runRewardedAdForGems(
      context: context,
      ref: ref,
      placement: AdPlacementPolicy.rewardedResultSupport,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final Object? extra = GoRouterState.of(context).extra;
    final QuizResultArgs? args = extra is QuizResultArgs ? extra : null;
    final List<QuizReviewItem> review = args?.review ?? const <QuizReviewItem>[];
    final int score = args?.score ?? 0;
    final int correct = args?.correctCount ?? 0;
    final int total = args?.totalQuestions ?? 0;
    final String badge = _badgeMessage(l10n, correct, total);
    final String? replayCategoryId = args?.categoryId;
    final bool canReplay = replayCategoryId != null && replayCategoryId.isNotEmpty;
    final AdRuntimeConfig adRuntime = ref.read(adRuntimeConfigProvider);
    final bool showRewarded = adRuntime.rewardedAdsEnabled && adRuntime.rewardedUnitId.isNotEmpty;
    final AuthState authState = ref.watch(authNotifierProvider);
    final int streak = authState is AuthAuthenticated ? authState.user.streak : 0;

    return Scaffold(
      body: Stack(
        children: <Widget>[
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: MediaQuery.sizeOf(context).height * 0.42,
            child: const DecoratedBox(
              decoration: BoxDecoration(gradient: AppGradients.resultWin),
            ),
          ),
          Positioned(
            right: -40,
            top: 60,
            child: CircleAvatar(
              radius: 70,
              backgroundColor: Colors.white.withValues(alpha: 0.06),
            ),
          ),
          Positioned(
            left: -30,
            top: 120,
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Colors.white.withValues(alpha: 0.05),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: MediaQuery.sizeOf(context).height * 0.55,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    Colors.transparent,
                    QuizGalaxyTokens.bg0.withValues(alpha: 0.92),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(AppDimensions.paddingLg, 0, AppDimensions.paddingLg, AppDimensions.paddingLg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => _goHome(context),
                      icon: const Icon(Icons.close_rounded, color: QuizGalaxyTokens.textPrimary),
                      style: IconButton.styleFrom(
                        backgroundColor: QuizGalaxyTokens.glassFill,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.paddingSm),
                  Builder(
                    builder: (BuildContext context) {
                      final bool perfect = total > 0 && correct == total;
                      const Widget trophy = Icon(
                        Icons.emoji_events_rounded,
                        size: AppDimensions.iconXl * 1.75,
                        color: AppColors.accent,
                      );
                      if (!perfect) {
                        return trophy
                            .animate()
                            .fadeIn(duration: 400.ms)
                            .scale(
                              begin: const Offset(0.6, 0.6),
                              end: const Offset(1, 1),
                              curve: Curves.elasticOut,
                              duration: 900.ms,
                            );
                      }
                      return trophy
                          .animate()
                          .fadeIn(duration: 400.ms)
                          .scale(
                            begin: const Offset(0.6, 0.6),
                            end: const Offset(1, 1),
                            curve: Curves.elasticOut,
                            duration: 900.ms,
                          )
                          .then(delay: 350.ms)
                          .shake(hz: 2, duration: 500.ms, curve: Curves.easeInOut);
                    },
                  ),
                  const SizedBox(height: AppDimensions.paddingMd),
                  Text(
                    l10n.resultTitle,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.exo2(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: QuizGalaxyTokens.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.paddingSm),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.paddingMd,
                        vertical: AppDimensions.paddingXs + 2,
                      ),
                      decoration: BoxDecoration(
                        gradient: AppGradients.ctaPurplePink,
                        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: QuizGalaxyTokens.purple.withValues(alpha: 0.35),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                      child: Text(
                        badge,
                        style: GoogleFonts.exo2(
                          fontSize: 13,
                          color: QuizGalaxyTokens.textPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  if (args?.friendResult != null) ...<Widget>[
                    const SizedBox(height: AppDimensions.paddingMd),
                    Container(
                      padding: const EdgeInsets.all(AppDimensions.paddingMd),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
                        color: QuizGalaxyTokens.glassFill,
                        border: Border.all(
                          color: QuizGalaxyTokens.cyan.withValues(alpha: 0.4),
                          width: 1.5,
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: <Color>[
                            QuizGalaxyTokens.cyan.withValues(alpha: 0.12),
                            QuizGalaxyTokens.glassFill,
                          ],
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Text(
                            l10n.friendQuizResultTitle,
                            style: GoogleFonts.exo2(
                              fontSize: 14,
                              color: QuizGalaxyTokens.textPrimary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: AppDimensions.paddingSm),
                          Text(
                            args!.friendResult!.waitingForOpponent
                                ? l10n.friendQuizWaitingOpponent
                                : args.friendResult!.tie == true
                                    ? l10n.friendQuizTie
                                    : args.friendResult!.youWon == true
                                        ? l10n.friendQuizYouWon
                                        : l10n.friendQuizTheyWon,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: QuizGalaxyTokens.textMuted,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          if (args.friendResult!.theirScore != null &&
                              !args.friendResult!.waitingForOpponent)
                            Padding(
                              padding: const EdgeInsets.only(top: AppDimensions.paddingXs),
                              child: Text(
                                l10n.friendQuizTheirScore(
                                  args.friendResult!.theirScore.toString(),
                                ),
                                style: GoogleFonts.exo2(
                                  fontSize: 12,
                                  color: QuizGalaxyTokens.cyan,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: AppDimensions.paddingLg),
                  Container(
                    width: double.infinity,
                      padding: const EdgeInsets.all(AppDimensions.paddingLg),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
                        color: QuizGalaxyTokens.glassFill,
                        border: Border.all(color: QuizGalaxyTokens.glassBorder, width: 1.5),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: QuizGalaxyTokens.purple.withValues(alpha: 0.12),
                            blurRadius: 24,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Text(
                            l10n.yourScore.toUpperCase(),
                            textAlign: TextAlign.center,
                            style: GoogleFonts.exo2(
                              fontSize: 12,
                              color: QuizGalaxyTokens.textMuted,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.0,
                            ),
                          ),
                          const SizedBox(height: AppDimensions.paddingXs),
                          Text(
                            '$score',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.exo2(
                              fontSize: 48,
                              color: QuizGalaxyTokens.purpleLight,
                              fontWeight: FontWeight.w900,
                              height: 1,
                              shadows: <Shadow>[
                                Shadow(
                                  color: QuizGalaxyTokens.purple.withValues(alpha: 0.5),
                                  blurRadius: 16,
                                ),
                              ],
                            ),
                          )
                              .animate()
                              .fadeIn(duration: 350.ms, delay: 100.ms)
                              .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1), curve: Curves.easeOutCubic),
                          const SizedBox(height: AppDimensions.paddingMd),
                          Row(
                            children: <Widget>[
                              Expanded(
                                child: _ResultMetricCard(
                                  icon: Icons.bolt_rounded,
                                  iconColor: QuizGalaxyTokens.gold,
                                  value: '+$score',
                                  label: l10n.leaderboardStatTotalXp,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _ResultMetricCard(
                                  icon: Icons.track_changes_rounded,
                                  iconColor: QuizGalaxyTokens.cyan,
                                  value: '${total == 0 ? 0 : ((correct / total) * 100).toInt()}%',
                                  label: l10n.statsAccuracy,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _ResultMetricCard(
                                  icon: Icons.local_fire_department_rounded,
                                  iconColor: const Color(0xFFF97316),
                                  value: '$streak',
                                  label: l10n.streakLabel,
                                ),
                              ),
                            ],
                          ).animate().fadeIn(duration: 400.ms, delay: 200.ms).slideY(begin: 0.08, end: 0, curve: Curves.easeOutCubic),
                          if (review.isNotEmpty) ...<Widget>[
                            const SizedBox(height: AppDimensions.paddingMd),
                            Text(
                              l10n.resultReviewTitle,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.exo2(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: QuizGalaxyTokens.textPrimary,
                              ),
                            ),
                            const SizedBox(height: AppDimensions.paddingSm),
                            Theme(
                              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                padding: EdgeInsets.zero,
                                  itemCount: review.length,
                                  itemBuilder: (BuildContext context, int index) {
                                    return _ResultReviewTile(
                                      item: review[index],
                                      index: index,
                                      l10n: l10n,
                                      onExplanationOpened: () => unawaited(
                                        ref.read(analyticsServiceProvider).logExplanationViewed(source: 'result_review'),
                                      ),
                                    );
                                  },
                                ),
                              ),
                          ] else
                            const SizedBox(height: AppDimensions.paddingLg),
                          if (canReplay)
                            QwButton(
                              label: l10n.playAgain,
                              onPressed: () => context.go('/home/quiz/$replayCategoryId'),
                            ),
                          if (canReplay) const SizedBox(height: AppDimensions.paddingSm),
                          if (showRewarded) ...<Widget>[
                            QwButton(
                              variant: QwButtonVariant.secondary,
                              label: l10n.rewardedAdButton,
                              onPressed: () => _onRewardedTap(l10n),
                            ),
                            const SizedBox(height: AppDimensions.paddingSm),
                          ],
                          QwButton(
                            variant: canReplay ? QwButtonVariant.secondary : QwButtonVariant.primary,
                            label: l10n.backToHome,
                            onPressed: () => _goHome(context),
                          ),
                          const SizedBox(height: AppDimensions.paddingSm),
                          QwButton(
                            variant: QwButtonVariant.secondary,
                            label: Localizations.localeOf(context).languageCode == 'hi'
                                ? 'दोस्तों को चैलेंज करें 📲'
                                : 'Challenge Friends 📲',
                            onPressed: () async {
                              final String shareUrl = ref.read(adRuntimeConfigProvider).shareAppUrl;
                              final String msg = Localizations.localeOf(context).languageCode == 'hi'
                                  ? '🔥 मैंने QuizWala पर $correct/$total स्कोर किया! क्या आप मेरा स्कोर बीट कर सकते हैं? अभी खेलें: $shareUrl'
                                  : '🔥 I just scored $correct/$total on QuizWala! Can you beat my score? Play now: $shareUrl';
                              await Share.share(msg);
                            },
                          ),
                          const SizedBox(height: AppDimensions.paddingSm),
                          const TelegramCommunityBanner(dense: true),
                        ],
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

class _ResultReviewTile extends ConsumerWidget {
  const _ResultReviewTile({
    required this.item,
    required this.index,
    required this.l10n,
    required this.onExplanationOpened,
  });

  final QuizReviewItem item;
  final int index;
  final AppLocalizations l10n;
  final VoidCallback onExplanationOpened;

  static String _optionLine(List<String> options, int idx) {
    if (idx < 0 || idx >= options.length) {
      return '—';
    }
    return '${String.fromCharCode(65 + idx)}. ${options[idx]}';
  }

  Future<void> _handleAiExplanation(BuildContext context, QuizReviewItem item, WidgetRef ref) async {
    final profileState = ref.read(profileNotifierProvider);
    
    bool isPremium = false;
    int gems = 0;
    if (profileState is ProfileLoaded) {
      isPremium = profileState.profile.isPremium;
      gems = profileState.profile.gems;
    }

    if (isPremium) {
      await _fetchAndShowAiExplanation(context, ref, item.questionId, null);
      return;
    }

    if (!context.mounted) return;
    final String? choice = await showDialog<String>(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          backgroundColor: QuizGalaxyTokens.bgMid,
          title: Text(
            'Explain with AI 🤖',
            style: GoogleFonts.exo2(fontWeight: FontWeight.bold, color: QuizGalaxyTokens.textPrimary),
          ),
          content: Text(
            'Unlock a detailed step-by-step AI explanation for this question. Premium members get this for free.',
            style: GoogleFonts.exo2(color: QuizGalaxyTokens.textMuted),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(ctx).pop('cancel'),
              child: Text(
                'Cancel',
                style: GoogleFonts.exo2(color: Colors.grey),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop('ad'),
              child: Text(
                'Watch Ad 📺',
                style: GoogleFonts.exo2(color: QuizGalaxyTokens.cyan, fontWeight: FontWeight.bold),
              ),
            ),
            if (gems >= 5)
              TextButton(
                onPressed: () => Navigator.of(ctx).pop('gems'),
                child: Text(
                  'Use 5 Gems 💎',
                  style: GoogleFonts.exo2(color: QuizGalaxyTokens.purpleLight, fontWeight: FontWeight.bold),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  'Need 5 Gems 💎',
                  style: GoogleFonts.exo2(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
          ],
        );
      },
    );

    if (!context.mounted) return;

    if (choice == 'gems') {
      await _fetchAndShowAiExplanation(context, ref, item.questionId, 'gems');
    } else if (choice == 'ad') {
      final RewardedAdService ads = ref.read(rewardedAdServiceProvider);
      if (!ads.isAdLoaded) {
        showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext ctx) {
            return Center(
              child: Card(
                color: QuizGalaxyTokens.bgMid,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: QuizGalaxyTokens.glassBorder),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const CircularProgressIndicator(color: QuizGalaxyTokens.cyan),
                      const SizedBox(height: 16),
                      Text(
                        'Loading Ad...',
                        style: GoogleFonts.exo2(
                          color: QuizGalaxyTokens.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );

        final bool loaded = await ads.preload().timeout(
          const Duration(seconds: 10),
          onTimeout: () => false,
        );

        if (context.mounted) {
          Navigator.of(context).pop();
        }

        if (!loaded) {
          if (context.mounted) {
            showGalaxySnackBar(context, l10n.errorGeneric);
          }
          return;
        }
      }

      if (!context.mounted) return;
      
      await ads.showIfReady(
        onUserEarnedReward: () async {
          unawaited(ref.read(analyticsServiceProvider).logRewardedAdCompleted(placement: 'explain_ai'));
          if (!context.mounted) return;
          await _fetchAndShowAiExplanation(context, ref, item.questionId, 'ad');
          unawaited(ads.preload());
        },
      );
    }
  }

  Future<void> _fetchAndShowAiExplanation(
    BuildContext context,
    WidgetRef ref,
    String questionId,
    String? method,
  ) async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: QuizGalaxyTokens.bgLight,
        elevation: 8,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          side: BorderSide(color: QuizGalaxyTokens.glassBorder),
        ),
        content: Row(
          children: <Widget>[
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Text(
              'AI is thinking...',
              style: GoogleFonts.exo2(
                color: QuizGalaxyTokens.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        duration: const Duration(seconds: 4),
      ),
    );

    final repo = ref.read(quizRepositoryProvider);
    final result = await repo.fetchAiExplanation(questionId: questionId, method: method);
    if (!context.mounted) return;
    
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    result.fold(
      (failure) {
        showGalaxySnackBar(context, failure.message);
      },
      (data) {
        final explanation = data['explanation'] as String? ?? 'No explanation generated.';
        if (method == 'gems') {
          ref.read(profileNotifierProvider.notifier).load(silent: true);
        }
        
        showQuizExplanationSheet(
          context,
          explanation: explanation,
          onOpened: () {},
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final IconData icon = item.isCorrect
        ? Icons.check_circle_rounded
        : item.isSkipped
            ? Icons.timer_off_rounded
            : Icons.cancel_rounded;
    final Color iconColor = item.isCorrect
        ? AppColors.success
        : item.isSkipped
            ? AppColors.textMuted(context)
            : cs.error;
    final String? exp = item.explanation?.trim();

    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.paddingXs),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        color: QuizGalaxyTokens.glassFill,
        border: Border.all(color: QuizGalaxyTokens.glassBorder),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingSm),
        childrenPadding: const EdgeInsets.only(
          left: AppDimensions.paddingSm,
          right: AppDimensions.paddingSm,
          bottom: AppDimensions.paddingSm,
        ),
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(icon, size: 22, color: iconColor),
            const SizedBox(width: AppDimensions.paddingSm),
            Expanded(
              child: Text(
                '${index + 1}. ${item.question}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.exo2(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: QuizGalaxyTokens.textPrimary,
                ),
              ),
            ),
          ],
        ),
        children: <Widget>[
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  if (item.isSkipped)
                    Text(
                      l10n.resultReviewSkipped,
                      style: GoogleFonts.rajdhani(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: QuizGalaxyTokens.textMuted,
                      ),
                    )
                  else
                    Text(
                      '${l10n.resultReviewYourPick}: ${_optionLine(item.options, item.userChoiceIndex!)}',
                      style: GoogleFonts.rajdhani(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: QuizGalaxyTokens.textMuted,
                      ),
                    ),
                  const SizedBox(height: AppDimensions.paddingXs),
                  Text(
                    '${l10n.resultReviewCorrectAnswer}: ${_optionLine(item.options, item.correctIndex)}',
                    style: GoogleFonts.rajdhani(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: QuizGalaxyTokens.textPrimary,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      if (exp != null && exp.isNotEmpty)
                        TextButton(
                          onPressed: () => showQuizExplanationSheet(
                            context,
                            explanation: exp,
                            onOpened: onExplanationOpened,
                          ),
                          child: Text(
                            l10n.resultReviewShowWhy,
                            style: GoogleFonts.exo2(
                              color: QuizGalaxyTokens.cyan,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      if (!item.isCorrect) ...<Widget>[
                        const SizedBox(width: 8),
                        TextButton.icon(
                          icon: const Icon(Icons.auto_awesome, size: 14, color: QuizGalaxyTokens.cyan),
                          onPressed: () => _handleAiExplanation(context, item, ref),
                          label: Text(
                            'Explain with AI 🤖',
                            style: GoogleFonts.exo2(
                              color: QuizGalaxyTokens.cyan,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ],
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

class _ResultMetricCard extends StatelessWidget {
  const _ResultMetricCard({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(
        color: QuizGalaxyTokens.glassFill,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: QuizGalaxyTokens.glassBorder, width: 1.2),
      ),
      child: Column(
        children: <Widget>[
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(height: 6),
          Text(
            value,
            style: GoogleFonts.exo2(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label.toUpperCase(),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.rajdhani(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: QuizGalaxyTokens.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
