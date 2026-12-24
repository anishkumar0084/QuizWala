import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/app/theme/app_colors.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_shell_background.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/providers/quiz_sound_effects_provider.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_inventory.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/state/profile_state.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/state/quiz_state.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/friend_quiz_launch_args.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/quiz_launch.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/quiz_notifier.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/quiz_result_args.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/widgets/explanation_bottom_sheet.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/limit_block_sheets.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/rewarded_ad_flow.dart';
import 'package:nebula_quiz_ai/core/ads/ad_placement_policy.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/widgets/option_tile_widget.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/widgets/progress_bar_widget.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/widgets/question_card_widget.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/widgets/timer_widget.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/core/widgets/common/qw_button.dart';
import 'package:nebula_quiz_ai/core/widgets/common/qw_error_widget.dart';
import 'package:nebula_quiz_ai/core/widgets/common/qw_loading.dart';

QuizLaunch? _quizLaunchFromRoute(BuildContext context) {
  final GoRouterState s = GoRouterState.of(context);
  final String path = s.uri.path;
  if (path.endsWith('/daily-quiz')) {
    return const QuizLaunchDaily();
  }
  if (path.endsWith('/practice-mistakes')) {
    return const QuizLaunchPracticeMistakes();
  }
  if (path.contains('/friend-quiz')) {
    final Object? extra = s.extra;
    if (extra is FriendQuizLaunchArgs) {
      return QuizLaunchFriend(
        inviteCode: extra.inviteCode,
        categoryId: extra.categoryId,
        questions: extra.questions,
      );
    }
    return null;
  }
  final String? categoryId = s.pathParameters['categoryId'];
  if (categoryId != null && categoryId.isNotEmpty) {
    final String? raw = s.uri.queryParameters['difficulty'];
    final QuestionDifficulty difficulty;
    switch ((raw ?? '').toLowerCase().trim()) {
      case 'easy':
        difficulty = QuestionDifficulty.easy;
        break;
      case 'hard':
        difficulty = QuestionDifficulty.hard;
        break;
      default:
        difficulty = QuestionDifficulty.medium;
    }
    return QuizLaunchCategory(categoryId: categoryId, difficulty: difficulty);
  }
  return null;
}

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final QuizLaunch? launch = _quizLaunchFromRoute(context);
    if (launch == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.quizTitle)),
        body: QwErrorWidget(message: l10n.errorGeneric),
      );
    }

    ref.listen<QuizState>(quizNotifierProvider(launch), (QuizState? previous, QuizState next) {
      if (next is QuizCompleted) {
        if (!context.mounted) return;
        context.go(
          '/home/result',
          extra: QuizResultArgs(
            categoryId: next.categoryId,
            score: next.score,
            correctCount: next.correctCount,
            totalQuestions: next.totalQuestions,
            review: next.review,
            friendResult: next.friendResult,
          ),
        );
        return;
      }
      if (next is QuizError) {
        final profileState = ref.read(profileNotifierProvider);
        final currentGems = profileState is ProfileLoaded ? profileState.profile.gems : 0;

        if (next.insufficientLives) {
          unawaited(showOutOfLivesSheet(
            context,
            currentGems: currentGems,
            onWatchAd: () async {
              await runRewardedAdForGems(
                context: context,
                ref: ref,
                placement: AdPlacementPolicy.rewardedShopGems,
              );
              return await ref.read(profileNotifierProvider.notifier).claimRewardedAdLife();
            },
            onUnlockWithGems: () => ref.read(profileNotifierProvider.notifier).purchaseShopItem('lives_refill'),
          ).then((success) {
            if (success && context.mounted) {
              if (launch is QuizLaunchCategory) {
                ref.read(quizNotifierProvider(launch).notifier).loadQuestions(launch.categoryId, launch.difficulty);
              }
            } else if (context.mounted) {
              context.go('/home');
            }
          }));
        } else if (next.dailyLimitExceeded) {
          unawaited(showDailyQuestionLimitSheet(
            context,
            currentGems: currentGems,
            onUnlockWithGems: () => ref.read(profileNotifierProvider.notifier).purchaseShopItem('extra_questions_pack'),
          ).then((success) {
            if (success && context.mounted) {
              if (launch is QuizLaunchCategory) {
                ref.read(quizNotifierProvider(launch).notifier).loadQuestions(launch.categoryId, launch.difficulty);
              }
            } else if (context.mounted) {
              context.go('/home');
            }
          }));
        }
      }
      if (previous is! QuizInProgress || next is! QuizInProgress) {
        return;
      }
      if (previous.currentIndex != next.currentIndex) {
        return;
      }
      final int i = next.currentIndex;
      final int? pa = previous.userAnswers[i];
      final int? ca = next.userAnswers[i];
      if (pa != null || ca == null) {
        return;
      }
      if (ca < 0) {
        HapticFeedback.selectionClick();
      } else {
        final q = next.currentQuestion;
        if (q != null) {
          if (ca == q.correctIndex) {
            HapticFeedback.mediumImpact();
            unawaited(ref.read(quizSoundEffectsProvider).playCorrect());
          } else {
            HapticFeedback.heavyImpact();
            unawaited(ref.read(quizSoundEffectsProvider).playWrong());
          }
        }
      }
    });

    final QuizState state = ref.watch(quizNotifierProvider(launch));
    final QuizNotifier quizNotifier = ref.read(quizNotifierProvider(launch).notifier);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        title: Builder(
          builder: (BuildContext context) {
            final bool friend = state is QuizInProgress && state.friendInviteCode != null;
            final bool daily = state is QuizInProgress && state.isDailyChallenge;
            return Text(
              friend
                  ? l10n.friendQuizTitle
                  : daily
                      ? l10n.dailyQuizTitle
                      : l10n.quizTitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            );
          },
        ),
      ),
      body: GalaxyShellBackground(
        gradient: AppGradients.galaxyAtmosphere,
        child: SafeArea(
          child: _QuizBody(
            l10n: l10n,
            state: state,
            quizNotifier: quizNotifier,
          ),
        ),
      ),
    );
  }
}

class _QuizBody extends ConsumerWidget {
  const _QuizBody({
    required this.l10n,
    required this.state,
    required this.quizNotifier,
  });

  final AppLocalizations l10n;
  final QuizState state;
  final QuizNotifier quizNotifier;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (state is QuizLoading || state is QuizInitial) {
      return QwLoading(message: l10n.loading);
    }
    if (state is QuizDailyAlreadyDone) {
      return Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingLg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(Icons.check_circle_outline_rounded, size: 72, color: AppColors.success),
            const SizedBox(height: AppDimensions.paddingLg),
            Text(
              l10n.dailyCompleteTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppDimensions.paddingSm),
            Text(
              l10n.dailyCompleteBody,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textMuted(context)),
            ),
            const SizedBox(height: AppDimensions.paddingXl),
            QwButton(label: l10n.backToHome, onPressed: () => context.go('/home')),
          ],
        ),
      );
    }
    if (state is QuizError) {
      final QuizError err = state as QuizError;
      return Column(
        children: <Widget>[
          Expanded(child: QwErrorWidget(message: err.message)),
          if (err.requiresRegistration) ...<Widget>[
            Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingLg),
              child: QwButton(
                label: l10n.registerButton,
                onPressed: () => context.push('/register'),
              ),
            ),
          ],
          if (!err.requiresRegistration && (err.insufficientLives || err.dailyLimitExceeded))
            Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingLg),
              child: QwButton(
                label: l10n.backToHome,
                onPressed: () => context.go('/home'),
              ),
            ),
        ],
      );
    }
    if (state is QuizInProgress) {
      final QuizInProgress s = state as QuizInProgress;
      final q = s.currentQuestion;
      if (q == null) {
        return QwErrorWidget(message: l10n.errorGeneric);
      }
      final int? answered = s.userAnswers[s.currentIndex];
      final bool show = answered != null;
      final String insightBody = (q.explanation ?? '').trim();
      final bool hasInsight = insightBody.isNotEmpty;
      final bool showPowerUps =
          !show && s.friendInviteCode == null && ref.read(authNotifierProvider) is AuthAuthenticated;
      final ProfileInventory? inv = ref.watch(profileNotifierProvider) is ProfileLoaded
          ? (ref.watch(profileNotifierProvider) as ProfileLoaded).profile.inventory
          : null;
      return Padding(
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.paddingMd,
          AppDimensions.paddingSm,
          AppDimensions.paddingMd,
          AppDimensions.paddingMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            QuizProgressBar(current: s.currentIndex, total: s.questions.length),
            const SizedBox(height: AppDimensions.paddingMd),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  child: Text(
                    l10n.questionProgress(s.currentIndex + 1, s.questions.length),
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: QuizGalaxyTokens.textMuted,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                  ),
                ),
                TimerWidget(secondsLeft: s.secondsLeft),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingMd),
            QuestionCardWidget(questionText: q.question),
            if (showPowerUps && inv != null) ...<Widget>[
              const SizedBox(height: AppDimensions.paddingSm),
              _QuizPowerUpBar(
                inventory: inv,
                fiftyFiftyUsed: s.fiftyFiftyUsedQuestionIndices.contains(s.currentIndex),
                freezeUsed: s.freezeUsedQuestionIndices.contains(s.currentIndex),
                xpBoosterActive: s.xpBoosterActive,
                onFiftyFifty: () async {
                  final String? err = await quizNotifier.useFiftyFifty();
                  if (err != null && context.mounted) {
                    showGalaxySnackBar(context, err);
                  }
                },
                onTimeFreeze: () async {
                  final String? err = await quizNotifier.useTimeFreeze();
                  if (err != null && context.mounted) {
                    showGalaxySnackBar(context, err);
                  }
                },
                onXpBooster: () {
                  final String? err = quizNotifier.activateXpBooster(ownedCount: inv.xpBooster);
                  if (err != null && context.mounted) {
                    showGalaxySnackBar(context, err);
                  } else if (context.mounted) {
                    showGalaxySnackBar(context, l10n.quizXpBoosterActive);
                  }
                },
              ),
            ],
            const SizedBox(height: AppDimensions.paddingMd),
            ...List<Widget>.generate(q.options.length, (int i) {
              if (!show && s.hiddenOptionIndices.contains(i)) {
                return const SizedBox.shrink();
              }
              return OptionTileWidget(
                key: ValueKey<String>('q${s.currentIndex}-o$i'),
                label: q.options[i],
                indexLabel: String.fromCharCode(65 + i),
                showResult: show,
                isSelected: answered == i,
                isCorrect: i == q.correctIndex,
                eliminated: !show && s.hiddenOptionIndices.contains(i),
                onTap: () => quizNotifier.answerQuestion(i),
              );
            }),
            if (show && hasInsight) ...<Widget>[
              const SizedBox(height: AppDimensions.paddingSm),
              Center(
                child: TextButton.icon(
                  style: TextButton.styleFrom(
                    foregroundColor: QuizGalaxyTokens.cyan,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                  ),
                  icon: const Icon(
                    Icons.auto_awesome_outlined,
                    size: 18,
                    color: QuizGalaxyTokens.cyan,
                  ),
                  label: Text(
                    l10n.explanationSheetBadge,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: QuizGalaxyTokens.cyan,
                        ),
                  ),
                  onPressed: () {
                    showQuizExplanationSheet(
                      context,
                      explanation: insightBody,
                      onOpened: () => unawaited(
                        ref.read(analyticsServiceProvider).logExplanationViewed(source: 'quiz_insight_tap'),
                      ),
                    );
                  },
                ),
              ),
            ],
            const Spacer(),
            if (show)
              QwButton(
                label: s.currentIndex >= s.questions.length - 1 ? l10n.finishQuiz : l10n.nextQuestion,
                onPressed: () {
                  unawaited(quizNotifier.nextQuestion());
                },
              ),
          ],
        ),
      );
    }
    if (state is QuizCompleted) {
      return QwLoading(message: l10n.loading);
    }
    return const SizedBox.shrink();
  }
}

class _QuizPowerUpBar extends StatelessWidget {
  const _QuizPowerUpBar({
    required this.inventory,
    required this.fiftyFiftyUsed,
    required this.freezeUsed,
    required this.xpBoosterActive,
    required this.onFiftyFifty,
    required this.onTimeFreeze,
    required this.onXpBooster,
  });

  final ProfileInventory inventory;
  final bool fiftyFiftyUsed;
  final bool freezeUsed;
  final bool xpBoosterActive;
  final Future<void> Function() onFiftyFifty;
  final Future<void> Function() onTimeFreeze;
  final VoidCallback onXpBooster;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Row(
      children: <Widget>[
        Expanded(
          child: _PowerChip(
            icon: Icons.filter_2_rounded,
            label: l10n.shopPower5050,
            count: inventory.fiftyFifty,
            used: fiftyFiftyUsed,
            onTap: () => unawaited(onFiftyFifty()),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _PowerChip(
            icon: Icons.timer_outlined,
            label: l10n.shopPowerFreeze,
            count: inventory.timeFreeze,
            used: freezeUsed,
            onTap: () => unawaited(onTimeFreeze()),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _PowerChip(
            icon: Icons.bolt_rounded,
            label: '2× XP',
            count: inventory.xpBooster,
            used: xpBoosterActive,
            onTap: onXpBooster,
          ),
        ),
      ],
    );
  }
}

class _PowerChip extends StatelessWidget {
  const _PowerChip({
    required this.icon,
    required this.label,
    required this.count,
    required this.used,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final int count;
  final bool used;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool enabled = count > 0 && !used;
    return Material(
      color: enabled
          ? AppColors.primary.withValues(alpha: 0.12)
          : Theme.of(context).disabledColor.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Column(
            children: <Widget>[
              Icon(icon, size: 18, color: enabled ? AppColors.primary : AppColors.textMuted(context)),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: enabled ? null : AppColors.textMuted(context),
                    ),
              ),
              Text(
                used ? '✓' : '×$count',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.textMuted(context),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
