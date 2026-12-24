import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/category_visual.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_primary_button.dart';
import 'package:nebula_quiz_ai/features/home/domain/entities/category_entity.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/state/profile_state.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/limit_block_sheets.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/rewarded_ad_flow.dart';
import 'package:nebula_quiz_ai/core/ads/ad_placement_policy.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';

/// HTML subject bottom sheet — difficulty tabs + start CTA.
Future<void> showSubjectStartSheet({
  required BuildContext context,
  required CategoryEntity category,
}) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (BuildContext ctx) {
      return _SubjectStartSheetBody(l10n: l10n, category: category);
    },
  );
}

class _SubjectStartSheetBody extends ConsumerStatefulWidget {
  const _SubjectStartSheetBody({required this.l10n, required this.category});

  final AppLocalizations l10n;
  final CategoryEntity category;

  @override
  ConsumerState<_SubjectStartSheetBody> createState() => _SubjectStartSheetBodyState();
}

class _SubjectStartSheetBodyState extends ConsumerState<_SubjectStartSheetBody> {
  int _difficulty = 1; // 0 easy 1 med 2 hard

  String get _diffParam {
    switch (_difficulty) {
      case 0:
        return 'easy';
      case 2:
        return 'hard';
      default:
        return 'medium';
    }
  }

  @override
  Widget build(BuildContext context) {
    final CategoryEntity c = widget.category;
    return Padding(
      padding: EdgeInsets.fromLTRB(12, 0, 12, MediaQuery.paddingOf(context).bottom + 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(22), bottom: Radius.circular(22)),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              const Color(0xFF12064A).withValues(alpha: 0.98),
              const Color(0xFF07021A).withValues(alpha: 0.99),
            ],
          ),
          border: Border.all(color: QuizGalaxyTokens.purple.withValues(alpha: 0.35)),
          boxShadow: <BoxShadow>[
            BoxShadow(color: Colors.black.withValues(alpha: 0.45), blurRadius: 24, offset: const Offset(0, -4)),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                widget.l10n.subjectPickTitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.exo2(fontSize: 17, fontWeight: FontWeight.w900, color: QuizGalaxyTokens.textPrimary),
              ),
              const SizedBox(height: 14),
              Row(
                children: <Widget>[
                  Expanded(child: _DiffChip(label: widget.l10n.difficultyEasy, on: _difficulty == 0, onTap: () => setState(() => _difficulty = 0))),
                  const SizedBox(width: 8),
                  Expanded(child: _DiffChip(label: widget.l10n.difficultyMedium, on: _difficulty == 1, onTap: () => setState(() => _difficulty = 1))),
                  const SizedBox(width: 8),
                  Expanded(child: _DiffChip(label: widget.l10n.difficultyHard, on: _difficulty == 2, onTap: () => setState(() => _difficulty = 2))),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                  color: QuizGalaxyTokens.glassFill,
                  border: Border.all(color: QuizGalaxyTokens.glassBorder),
                ),
                child: Row(
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: CategoryVisual.gradient(c.id),
                      ),
                      child: Icon(CategoryVisual.icon(c.id), color: Colors.white, size: 26),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(c.title, style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary)),
                          Text(
                            widget.l10n.questionCountLabel(c.questionCount),
                            style: const TextStyle(fontSize: 12, color: QuizGalaxyTokens.textMuted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              GalaxyPrimaryButton(
                label: widget.l10n.subjectPickStart,
                onPressed: () async {
                  HapticFeedback.mediumImpact();
                  
                  final auth = ref.read(authNotifierProvider);
                  final profileState = ref.read(profileNotifierProvider);

                  if (auth is AuthAuthenticated && profileState is ProfileLoaded) {
                    final profile = profileState.profile;
                    
                    if (!profile.isPremium) {
                      // 1. Check lives first
                      if (profile.livesCurrent < 1) {
                        Navigator.of(context).pop(); // Close subject start sheet
                        
                        final refilled = await showOutOfLivesSheet(
                          context,
                          currentGems: profile.gems,
                          onWatchAd: () async {
                            await runRewardedAdForGems(
                              context: context,
                              ref: ref,
                              placement: AdPlacementPolicy.rewardedShopGems,
                            );
                            // Call API to claim ad life
                            final success = await ref.read(profileNotifierProvider.notifier).claimRewardedAdLife();
                            return success;
                          },
                          onUnlockWithGems: () => ref.read(profileNotifierProvider.notifier).purchaseShopItem('lives_refill'),
                        );
                        
                        if (refilled) {
                          if (context.mounted) {
                            context.push('/home/quiz/${c.id}?difficulty=$_diffParam');
                          }
                        }
                        return;
                      }

                      // 2. Fetch daily question limit status

                      final repo = ref.read(profileRepositoryProvider);
                      final nudgeRes = await repo.fetchMonetizationNudge();

                      bool questionsLimitReached = false;
                      nudgeRes.fold(
                        (_) {},
                        (data) {
                          if (data['action'] == 'trigger_limit_block' && data['limitType'] == 'questions') {
                            questionsLimitReached = true;
                          }
                        }
                      );

                      if (questionsLimitReached) {
                        if (!context.mounted) return;
                        Navigator.of(context).pop(); // Close subject start sheet
                        
                        final unlocked = await showDailyQuestionLimitSheet(
                          context,
                          currentGems: profile.gems,
                          onUnlockWithGems: () => ref.read(profileNotifierProvider.notifier).purchaseShopItem('extra_questions_pack'),
                        );
                        
                        if (unlocked) {
                          if (context.mounted) {
                            context.push('/home/quiz/${c.id}?difficulty=$_diffParam');
                          }
                        }
                        return;
                      }
                    }
                  }

                  if (!context.mounted) return;
                  Navigator.of(context).pop();
                  context.push('/home/quiz/${c.id}?difficulty=$_diffParam');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DiffChip extends StatelessWidget {
  const _DiffChip({required this.label, required this.on, required this.onTap});

  final String label;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Ink(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: on ? QuizGalaxyTokens.purple.withValues(alpha: 0.25) : Colors.white.withValues(alpha: 0.05),
            border: Border.all(
              color: on ? QuizGalaxyTokens.purple : Colors.white.withValues(alpha: 0.12),
              width: on ? 2 : 1,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.exo2(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: on ? QuizGalaxyTokens.textPrimary : QuizGalaxyTokens.textMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
