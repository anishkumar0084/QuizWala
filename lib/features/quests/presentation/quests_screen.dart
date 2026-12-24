import 'dart:async' show unawaited, Timer;
import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_shell_background.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/error/exceptions.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/features/leaderboard/presentation/widgets/galaxy_leaderboard_helpers.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:nebula_quiz_ai/features/quests/data/quests_models.dart';
import 'package:nebula_quiz_ai/core/ads/ad_placement_policy.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/ad_banner_slot.dart';
import 'package:nebula_quiz_ai/features/quests/presentation/quests_notifier.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// Loads live quests + progress from `GET /v1/quests`; claims via `POST .../claim`.
class QuestsScreen extends ConsumerStatefulWidget {
  const QuestsScreen({super.key});

  @override
  ConsumerState<QuestsScreen> createState() => _QuestsScreenState();
}

class _QuestsScreenState extends ConsumerState<QuestsScreen> {
  int _tabIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _gap() => const SizedBox(height: 10);

  List<QuestItem> _filtered(AppLocalizations l10n, QuestsOverview overview) {
    final List<QuestItem> all = overview.quests;
    switch (_tabIndex) {
      case 0:
        return all.where((QuestItem q) => q.tab == 'daily').toList();
      case 1:
        return all.where((QuestItem q) => q.tab == 'weekly').toList();
      case 2:
        return all.where((QuestItem q) => q.tab == 'special').toList();
      case 3:
        return all.where((QuestItem q) => q.claimed).toList();
      default:
        return <QuestItem>[];
    }
  }

  LinearGradient _barGradient(QuestItem q) {
    switch (q.difficulty) {
      case 'easy':
        return const LinearGradient(colors: <Color>[Color(0xFF0891B2), QuizGalaxyTokens.cyan]);
      case 'hard':
        return const LinearGradient(colors: <Color>[Color(0xFF9D174D), QuizGalaxyTokens.pink]);
      case 'legendary':
        return const LinearGradient(colors: <Color>[Color(0xFFD97706), QuizGalaxyTokens.gold]);
      default:
        return const LinearGradient(colors: <Color>[Color(0xFF7C3AED), Color(0xFFA855F7)]);
    }
  }

  _QcIconStyle _iconStyle(QuestItem q) {
    switch (q.difficulty) {
      case 'easy':
        return _QcIconStyle.cyan;
      case 'hard':
        return _QcIconStyle.pink;
      case 'legendary':
        return _QcIconStyle.gold;
      default:
        return _QcIconStyle.purple;
    }
  }

  String _difficultyLabel(AppLocalizations l10n, QuestItem q) {
    switch (q.difficulty) {
      case 'easy':
        return l10n.difficultyEasy;
      case 'hard':
        return l10n.difficultyHard;
      case 'legendary':
        return l10n.questCardLegendary;
      default:
        return l10n.difficultyMedium;
    }
  }

  _DiffKind _diffKind(QuestItem q) {
    switch (q.difficulty) {
      case 'easy':
        return _DiffKind.easy;
      case 'hard':
        return _DiffKind.hard;
      case 'legendary':
        return _DiffKind.legend;
      default:
        return _DiffKind.med;
    }
  }

  String _timeLabel(AppLocalizations l10n, QuestItem q) {
    if (q.claimed) {
      return l10n.questCardDone;
    }
    try {
      final DateTime end = DateTime.parse(q.expiresAt).toUtc();
      final Duration d = end.difference(DateTime.now().toUtc());
      if (d.inSeconds <= 0) {
        return l10n.questCardDone;
      }
      final String timeStr = _formatQuestDuration(d);
      final String locale = Localizations.localeOf(context).languageCode;
      if (locale == 'hi') {
        return "⏱ $timeStr बाकी";
      }
      return "⏱ $timeStr left";
    } catch (_) {
      return l10n.questCardDone;
    }
  }

  String _formatQuestDuration(Duration d) {
    if (d <= Duration.zero) {
      return '00:00:00';
    }
    final int days = d.inDays;
    final int hours = d.inHours % 24;
    final int minutes = d.inMinutes % 60;
    final int seconds = d.inSeconds % 60;

    final String hStr = hours.toString().padLeft(2, '0');
    final String mStr = minutes.toString().padLeft(2, '0');
    final String sStr = seconds.toString().padLeft(2, '0');

    if (days > 0) {
      final String dLabel = Localizations.localeOf(context).languageCode == 'hi' ? 'दि' : 'd';
      return '$days$dLabel $hStr:$mStr:$sStr';
    }
    return '$hStr:$mStr:$sStr';
  }

  Future<void> _claim(QuestItem q, AppLocalizations l10n) async {
    try {
      await ref.read(questsRemoteDataSourceProvider).claimReward(q.id);
      ref.invalidate(profileNotifierProvider);
      ref.invalidate(questsOverviewProvider);
      if (!mounted) {
        return;
      }
      showGalaxySnackBar(context, l10n.questsClaimToast);
    } on ServerException catch (e) {
      if (!mounted) {
        return;
      }
      showGalaxySnackBar(context, e.message);
    }
  }

  Widget _questCard(AppLocalizations l10n, QuestItem q) {
    final int pct = q.target <= 0 ? 0 : math.min(100, (q.current * 100 ~/ q.target));
    final String xpLabel =
        '+${q.rewardXp} XP${q.rewardGems > 0 ? ' · 💎 ${q.rewardGems}' : ''}';
    return _QuestCard(
      iconEmoji: q.iconEmoji,
      iconStyle: _iconStyle(q),
      title: q.title,
      difficultyLabel: _difficultyLabel(l10n, q),
      difficultyKind: _diffKind(q),
      desc: q.description,
      xpLabel: xpLabel,
      timeLabel: _timeLabel(l10n, q),
      progressLabel: l10n.questCardProgress(q.current.clamp(0, q.target), q.target),
      pct: pct,
      barGradient: _barGradient(q),
      legendary: q.difficulty == 'legendary',
      completed: q.completed,
      onClaim: q.claimable ? () => unawaited(_claim(q, l10n)) : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AsyncValue<QuestsOverview> questsAsync = ref.watch(questsOverviewProvider);

    final List<String> tabs = <String>[
      l10n.questsTabDaily,
      l10n.questsTabWeekly,
      l10n.questsTabSpecial,
      l10n.questsTabCompleted,
    ];

    return Scaffold(
      extendBody: true,
      body: GalaxyShellBackground(
        child: SafeArea(
          bottom: false,
          child: questsAsync.when(
            data: (QuestsOverview overview) {
              return Column(
                children: <Widget>[
                  Expanded(
                    child: RefreshIndicator(
                      color: QuizGalaxyTokens.green,
                      onRefresh: () => ref.refresh(questsOverviewProvider.future),
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(bottom: 24),
                        children: <Widget>[
                          _QuestHero(l10n: l10n, summary: overview.summary),
                          Builder(
                            builder: (BuildContext ctx) {
                              final List<QuestItem> claimable =
                                  overview.quests.where((QuestItem q) => q.claimable).toList();
                              if (claimable.isEmpty) {
                                return const SizedBox.shrink();
                              }
                              return Padding(
                                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: <Widget>[
                                    Text(
                                      '🎁 UNCLAIMED REWARDS (${claimable.length})',
                                      style: GoogleFonts.exo2(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w900,
                                        color: QuizGalaxyTokens.green,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    ...List<Widget>.generate(claimable.length, (int index) {
                                      return Padding(
                                        padding: const EdgeInsets.only(bottom: 8),
                                        child: _questCard(l10n, claimable[index]),
                                      );
                                    }),
                                  ],
                                ),
                              );
                            },
                          ),
                          SizedBox(
                            height: 44,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                              itemCount: tabs.length,
                              separatorBuilder: (_, __) => const SizedBox(width: 8),
                              itemBuilder: (BuildContext context, int i) {
                                final bool active = i == _tabIndex;
                                return GestureDetector(
                                  onTap: () => setState(() => _tabIndex = i),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                        color: active
                                            ? QuizGalaxyTokens.green.withValues(alpha: 0.6)
                                            : QuizGalaxyTokens.glassBorder,
                                        width: 1.5,
                                      ),
                                      gradient: active
                                          ? const LinearGradient(
                                              colors: <Color>[
                                                Color(0x6610B981),
                                                Color(0x4D06B6D4),
                                              ],
                                            )
                                          : null,
                                      color: active ? null : QuizGalaxyTokens.glassFill,
                                    ),
                                    child: Text(
                                      tabs[i],
                                      style: GoogleFonts.exo2(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color:
                                            active ? QuizGalaxyTokens.textPrimary : QuizGalaxyTokens.textMuted,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: Builder(
                              builder: (BuildContext ctx) {
                                final List<QuestItem> filtered = _filtered(l10n, overview);
                                if (filtered.isEmpty) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 32),
                                    child: Text(
                                      l10n.questsTabEmpty,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: QuizGalaxyTokens.textMuted,
                                      ),
                                    ),
                                  );
                                }
                                return Column(
                                  children: <Widget>[
                                    for (int i = 0; i < filtered.length; i++) ...<Widget>[
                                      if (i > 0) _gap(),
                                      _questCard(l10n, filtered[i]),
                                    ],
                                  ],
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const AdBannerSlot(placement: AdPlacementPolicy.bannerQuests),
                ],
              );
            },
            loading: () => const Center(
              child: Padding(
                padding: EdgeInsets.only(top: 120),
                child: CircularProgressIndicator(color: QuizGalaxyTokens.green),
              ),
            ),
            error: (Object e, _) => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      e.toString(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: QuizGalaxyTokens.textPrimary),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () {
                        ref.invalidate(questsOverviewProvider);
                      },
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuestHero extends StatelessWidget {
  const _QuestHero({required this.l10n, required this.summary});

  final AppLocalizations l10n;
  final QuestsSummary summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 18, 14, 14),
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
                        QuizGalaxyTokens.green.withValues(alpha: 0.2),
                        QuizGalaxyTokens.cyan.withValues(alpha: 0.15),
                      ],
                    ),
                    border: Border.all(color: QuizGalaxyTokens.green.withValues(alpha: 0.4), width: 1.5),
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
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
                              '🎯 ${l10n.questsTitle}',
                              style: GoogleFonts.exo2(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: QuizGalaxyTokens.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              l10n.questsHeroSubtitle,
                              style: const TextStyle(
                                fontSize: 12,
                                color: QuizGalaxyTokens.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: QuizGalaxyTokens.green.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: QuizGalaxyTokens.green.withValues(alpha: 0.5), width: 1.5),
                        ),
                        child: Column(
                          children: <Widget>[
                            Text(
                              l10n.questsDoneTodayRatio(
                                summary.dailyDone,
                                math.max(summary.dailyTotal, 1),
                              ),
                              style: GoogleFonts.exo2(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: QuizGalaxyTokens.green,
                              ),
                            ),
                            Text(
                              l10n.questsDoneTodayLabel,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: QuizGalaxyTokens.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _QProgStat(
                          value: '${summary.completedLast30Days}',
                          label: l10n.questsStatCompleted,
                          color: QuizGalaxyTokens.green,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _QProgStat(
                          value: galaxyFormatScore(summary.xpEarnedLast30Days),
                          label: l10n.questsStatXpEarned,
                          color: QuizGalaxyTokens.gold,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _QProgStat(
                          value: '${summary.activeIncomplete}',
                          label: l10n.questsStatActive,
                          color: QuizGalaxyTokens.cyan,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _QProgStat(
                          value: '${summary.gemsEarnedLast30Days}',
                          label: l10n.questsStatGems,
                          color: QuizGalaxyTokens.pink,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              right: -5,
              top: -10,
              child: IgnorePointer(
                child: Text(
                  '🎯',
                  style: TextStyle(
                    fontSize: 90,
                    height: 1,
                    color: Colors.white.withValues(alpha: 0.07),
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

class _QProgStat extends StatelessWidget {
  const _QProgStat({
    required this.value,
    required this.label,
    required this.color,
  });

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: <Widget>[
          Text(
            value,
            style: GoogleFonts.exo2(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: QuizGalaxyTokens.textMuted,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}

enum _QcIconStyle { purple, green, gold, cyan, pink }

enum _DiffKind { easy, med, hard, legend }

class _QuestCard extends StatelessWidget {
  const _QuestCard({
    required this.iconEmoji,
    required this.iconStyle,
    required this.title,
    required this.difficultyLabel,
    required this.difficultyKind,
    required this.desc,
    required this.xpLabel,
    required this.timeLabel,
    required this.progressLabel,
    required this.pct,
    required this.barGradient,
    this.completed = false,
    this.legendary = false,
    this.onClaim,
  });

  final String iconEmoji;
  final _QcIconStyle iconStyle;
  final String title;
  final String difficultyLabel;
  final _DiffKind difficultyKind;
  final String desc;
  final String xpLabel;
  final String timeLabel;
  final String progressLabel;
  final int pct;
  final LinearGradient barGradient;
  final bool completed;
  final bool legendary;
  final VoidCallback? onClaim;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final _IconColors ic = _iconColors(iconStyle);
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: QuizGalaxyTokens.glassFill,
              border: Border.all(
                color: completed
                    ? QuizGalaxyTokens.green.withValues(alpha: 0.4)
                    : legendary
                        ? QuizGalaxyTokens.gold.withValues(alpha: 0.5)
                        : QuizGalaxyTokens.glassBorder,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      width: 46,
                      height: 46,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: ic.bg,
                        border: Border.all(color: ic.border, width: 1.5),
                      ),
                      child: Text(iconEmoji, style: const TextStyle(fontSize: 22)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 6,
                            runSpacing: 4,
                            children: <Widget>[
                              Text(
                                title,
                                style: GoogleFonts.exo2(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: QuizGalaxyTokens.textPrimary,
                                ),
                              ),
                              _DiffBadge(label: difficultyLabel, kind: difficultyKind),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            desc,
                            style: const TextStyle(
                              fontSize: 11,
                              height: 1.4,
                              color: QuizGalaxyTokens.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        Text(
                          xpLabel,
                          style: GoogleFonts.exo2(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: QuizGalaxyTokens.gold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          timeLabel,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: completed ? QuizGalaxyTokens.green : QuizGalaxyTokens.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      progressLabel,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: QuizGalaxyTokens.textMuted,
                      ),
                    ),
                    Text(
                      '$pct%',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: _pctColor(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: SizedBox(
                    height: 6,
                    child: Stack(
                      fit: StackFit.expand,
                      children: <Widget>[
                        Container(color: Colors.white.withValues(alpha: 0.08)),
                        FractionallySizedBox(
                          widthFactor: pct / 100,
                          alignment: AlignmentDirectional.centerStart,
                          child: DecoratedBox(decoration: BoxDecoration(gradient: barGradient)),
                        ),
                      ],
                    ),
                  ),
                ),
                if (completed && onClaim != null) ...<Widget>[
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: QuizGalaxyTokens.green,
                        foregroundColor: QuizGalaxyTokens.bg0,
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      onPressed: onClaim,
                      child: Text(
                        l10n.questsClaimReward,
                        style: GoogleFonts.exo2(fontSize: 11, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (completed)
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: <Color>[Color(0xFF059669), QuizGalaxyTokens.green],
                  ),
                  boxShadow: <BoxShadow>[
                    BoxShadow(color: QuizGalaxyTokens.green.withValues(alpha: 0.5), blurRadius: 10),
                  ],
                ),
                child: const Text('✓', style: TextStyle(fontSize: 14, color: Colors.white)),
              ),
            ),
        ],
      ),
    );
  }

  Color _pctColor() {
    if (completed) return QuizGalaxyTokens.green;
    if (legendary) return QuizGalaxyTokens.gold;
    if (pct >= 60) return QuizGalaxyTokens.purple;
    if (pct >= 40) return QuizGalaxyTokens.pink;
    return QuizGalaxyTokens.cyan;
  }
}

class _IconColors {
  const _IconColors({required this.bg, required this.border});
  final Color bg;
  final Color border;
}

_IconColors _iconColors(_QcIconStyle s) {
  switch (s) {
    case _QcIconStyle.purple:
      return _IconColors(
        bg: QuizGalaxyTokens.purple.withValues(alpha: 0.25),
        border: QuizGalaxyTokens.purple.withValues(alpha: 0.5),
      );
    case _QcIconStyle.green:
      return _IconColors(
        bg: QuizGalaxyTokens.green.withValues(alpha: 0.25),
        border: QuizGalaxyTokens.green.withValues(alpha: 0.5),
      );
    case _QcIconStyle.gold:
      return _IconColors(
        bg: QuizGalaxyTokens.gold.withValues(alpha: 0.25),
        border: QuizGalaxyTokens.gold.withValues(alpha: 0.5),
      );
    case _QcIconStyle.cyan:
      return _IconColors(
        bg: QuizGalaxyTokens.cyan.withValues(alpha: 0.25),
        border: QuizGalaxyTokens.cyan.withValues(alpha: 0.5),
      );
    case _QcIconStyle.pink:
      return _IconColors(
        bg: QuizGalaxyTokens.pink.withValues(alpha: 0.25),
        border: QuizGalaxyTokens.pink.withValues(alpha: 0.5),
      );
  }
}

class _DiffBadge extends StatelessWidget {
  const _DiffBadge({required this.label, required this.kind});

  final String label;
  final _DiffKind kind;

  @override
  Widget build(BuildContext context) {
    late final Color bg;
    late final Color border;
    late final Color fg;
    switch (kind) {
      case _DiffKind.easy:
        bg = QuizGalaxyTokens.green.withValues(alpha: 0.15);
        border = QuizGalaxyTokens.green.withValues(alpha: 0.3);
        fg = QuizGalaxyTokens.green;
      case _DiffKind.med:
        bg = QuizGalaxyTokens.gold.withValues(alpha: 0.15);
        border = QuizGalaxyTokens.gold.withValues(alpha: 0.3);
        fg = QuizGalaxyTokens.gold;
      case _DiffKind.hard:
        bg = QuizGalaxyTokens.red.withValues(alpha: 0.15);
        border = QuizGalaxyTokens.red.withValues(alpha: 0.3);
        fg = QuizGalaxyTokens.red;
      case _DiffKind.legend:
        bg = QuizGalaxyTokens.gold.withValues(alpha: 0.2);
        border = QuizGalaxyTokens.gold.withValues(alpha: 0.5);
        fg = QuizGalaxyTokens.gold;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}
