import 'dart:async' show Timer, unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_shell_background.dart';
import 'package:nebula_quiz_ai/app/theme/category_visual.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/constants/app_constants.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/battle/presentation/battle_live_notifier.dart';
import 'package:nebula_quiz_ai/features/battle/presentation/battle_live_state.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/features/home/domain/entities/category_entity.dart';
import 'package:nebula_quiz_ai/features/home/presentation/home_notifier.dart';
import 'package:nebula_quiz_ai/features/home/presentation/state/home_state.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/friend_quiz_sheet.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/limit_block_sheets.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/state/profile_state.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';

/// Battle Arena — live Socket.IO matchmaking, friend quiz sheet, modes & categories.
class BattleScreen extends ConsumerStatefulWidget {
  const BattleScreen({super.key});

  @override
  ConsumerState<BattleScreen> createState() => _BattleScreenState();
}

class _BattleModeData {
  const _BattleModeData({
    required this.icon,
    required this.nameKey,
    required this.descKey,
    required this.tone,
  });

  final String icon;
  final String nameKey; // maps to l10n getter by index
  final String descKey;
  final _ModeTone tone;
}

enum _ModeTone { red, blue, gold, purple }

/// Aligns with server `battle-mode-config` question counts × `quizScorePerCorrect`.
int _battleMaxXpForModeIndex(int modeIndex) {
  switch (modeIndex.clamp(0, 3)) {
    case 0:
      return 5 * AppConstants.quizScorePerCorrect;
    case 1:
      return 10 * AppConstants.quizScorePerCorrect;
    case 2:
      return 15 * AppConstants.quizScorePerCorrect;
    default:
      return 12 * AppConstants.quizScorePerCorrect;
  }
}

class _BattleScreenState extends ConsumerState<BattleScreen> {
  static const List<_BattleModeData> _modes = <_BattleModeData>[
    _BattleModeData(
      icon: '⚡',
      nameKey: 'quick',
      descKey: 'quick',
      tone: _ModeTone.red,
    ),
    _BattleModeData(
      icon: '🧠',
      nameKey: 'classic',
      descKey: 'classic',
      tone: _ModeTone.blue,
    ),
    _BattleModeData(
      icon: '👑',
      nameKey: 'ranked',
      descKey: 'ranked',
      tone: _ModeTone.gold,
    ),
    _BattleModeData(
      icon: '💀',
      nameKey: 'sudden',
      descKey: 'sudden',
      tone: _ModeTone.purple,
    ),
  ];

  int _modeIndex = 0;
  /// `null` = Random category (server picks).
  String? _selectedCategoryId;
  String? _handledChallengeCode;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      ref.invalidate(battleOnlineCountProvider);
    });
    Future<void>.microtask(() async {
      if (!mounted) {
        return;
      }
      final HomeState s = ref.read(homeNotifierProvider);
      if (s is HomeInitial || s is HomeError) {
        await ref.read(homeNotifierProvider.notifier).loadCategories();
      }
    });
  }

  String _modeApi(int index) {
    switch (index.clamp(0, 3)) {
      case 0:
        return 'quick';
      case 1:
        return 'classic';
      case 2:
        return 'ranked';
      default:
        return 'sudden';
    }
  }

  void _cancelMatchmaking() {
    ref.read(battleLiveNotifierProvider.notifier).cancelMatchmaking();
  }

  Future<void> _startMatchmaking() async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AuthState auth = ref.read(authNotifierProvider);
    if (auth is! AuthAuthenticated) {
      showGalaxySnackBar(context, l10n.battleSignInForLive);
      return;
    }

    final profileState = ref.read(profileNotifierProvider);
    if (profileState is ProfileLoaded && !profileState.profile.isPremium) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Checking daily limits...'),
            duration: Duration(milliseconds: 500),
          ),
        );
      }

      final repo = ref.read(profileRepositoryProvider);
      final nudgeRes = await repo.fetchMonetizationNudge();

      if (mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
      }

      bool battlesLimitReached = false;
      nudgeRes.fold(
        (_) {},
        (data) {
          if (data['action'] == 'trigger_limit_block' && data['limitType'] == 'battles') {
            battlesLimitReached = true;
          }
        }
      );

      if (battlesLimitReached) {
        if (mounted) {
          final unlocked = await showDailyBattleLimitSheet(
            context,
            currentGems: profileState.profile.gems,
            onUnlockWithGems: () => ref.read(profileNotifierProvider.notifier).purchaseShopItem('extra_battles_pack'),
          );
          if (unlocked) {
            unawaited(_startMatchmaking());
          }
        }
        return;
      }
    }

    await ref.read(battleLiveNotifierProvider.notifier).findMatch(
          mode: _modeApi(_modeIndex),
          categoryId: _selectedCategoryId,
        );
    final BattleLiveState s = ref.read(battleLiveNotifierProvider);
    if (!mounted) {
      return;
    }
    if (s.errorMessage != null && s.phase == BattleLivePhase.idle) {
      showGalaxySnackBar(context, s.errorMessage!);
    }
  }

  void _openFriendSheet(List<CategoryEntity> categories) {
    unawaited(showFriendQuizBottomSheet(context, categories: categories));
  }

  void _showChallengeInviteDialog(String code, String challenger, String category) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF12064A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
            side: BorderSide(color: QuizGalaxyTokens.purple.withValues(alpha: 0.4)),
          ),
          title: Text(
            'Live Battle Challenge! ⚔️',
            style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary),
          ),
          content: Text(
            '$challenger has challenged you to a live quiz battle in $category!',
            style: const TextStyle(color: QuizGalaxyTokens.textPrimary),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                context.go('/home/battle'); // clear query params
              },
              child: const Text('Decline', style: TextStyle(color: QuizGalaxyTokens.textMuted)),
            ),
            FilledButton(
              onPressed: () async {
                Navigator.of(ctx).pop();
                context.go('/home/battle'); // clear query params
                await ref.read(battleLiveNotifierProvider.notifier).findMatch(
                  mode: 'quick',
                  categoryId: code,
                  inviteOpponentName: challenger,
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: QuizGalaxyTokens.cyan,
              ),
              child: const Text('Accept', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final HomeState home = ref.watch(homeNotifierProvider);
    final BattleLiveState live = ref.watch(battleLiveNotifierProvider);
    final AsyncValue<int> onlineAv = ref.watch(battleOnlineCountProvider);

    final GoRouterState routerState = GoRouterState.of(context);
    final String? challengeCode = routerState.uri.queryParameters['challengeCode'];
    if (challengeCode != null && challengeCode != _handledChallengeCode) {
      _handledChallengeCode = challengeCode;
      final String challenger = routerState.uri.queryParameters['challengerName'] ?? 'Friend';
      final String category = routerState.uri.queryParameters['categoryName'] ?? 'Quiz';
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showChallengeInviteDialog(challengeCode, challenger, category);
      });
    }
    final String onlineLine = onlineAv.when(
      data: (int n) => l10n.battleOnlinePulse(n),
      loading: () => l10n.battleOnlinePulse(0),
      error: (_, _) => l10n.battleOnlinePulse(0),
    );

    ref.listen(battleLiveNotifierProvider, (BattleLiveState? prev, BattleLiveState next) {
      if (next.phase == BattleLivePhase.countdown &&
          next.roomId != null &&
          prev?.phase != BattleLivePhase.countdown &&
          context.mounted) {
        context.push('/home/live-battle');
      }
    });

    final bool finding =
        live.phase == BattleLivePhase.connecting || live.phase == BattleLivePhase.finding;

    // Shell keeps bottom nav visible; reserve space above bar + home indicator.
    const double bottomNavPad = 20;

    return Scaffold(
      backgroundColor: QuizGalaxyTokens.appShell1,
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          l10n.battleArenaTitle,
          style: GoogleFonts.exo2(
            fontWeight: FontWeight.w800,
            color: QuizGalaxyTokens.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: GalaxyShellBackground(
        child: SafeArea(
          top: false,
          bottom: false,
          child: finding
              ? _MatchmakingPanel(
                  l10n: l10n,
                  onlineCount: onlineAv.maybeWhen(
                    data: (int n) => n,
                    orElse: () => 0,
                  ),
                  inviteOpponentName: live.inviteOpponentName,
                  onCancel: _cancelMatchmaking,
                )
              : _BattleContent(
                  l10n: l10n,
                  bottomInset: bottomNavPad,
                  home: home,
                  onlinePulseLine: onlineLine,
                  modes: _modes,
                  modeIndex: _modeIndex,
                  onMode: (int i) => setState(() => _modeIndex = i),
                  selectedCategoryId: _selectedCategoryId,
                  onPickCategory: (String? id) => setState(() => _selectedCategoryId = id),
                  onFindMatch: () => unawaited(_startMatchmaking()),
                  onInviteFriend: () {
                    if (home is HomeLoaded && home.categories.isNotEmpty) {
                      _openFriendSheet(home.categories);
                    } else {
                      showGalaxySnackBar(context, l10n.battleCategoriesLoading);
                    }
                  },
                  modeLabel: _modeLabel,
                  modeDesc: _modeDesc,
                ),
        ),
      ),
    );
  }

  String _modeLabel(AppLocalizations l10n, _BattleModeData m) {
    switch (m.nameKey) {
      case 'quick':
        return l10n.battleModeQuickTitle;
      case 'classic':
        return l10n.battleModeClassicTitle;
      case 'ranked':
        return l10n.battleModeRankedTitle;
      default:
        return l10n.battleModeSuddenTitle;
    }
  }

  String _modeDesc(AppLocalizations l10n, _BattleModeData m) {
    switch (m.descKey) {
      case 'quick':
        return l10n.battleModeQuickDesc;
      case 'classic':
        return l10n.battleModeClassicDesc;
      case 'ranked':
        return l10n.battleModeRankedDesc;
      default:
        return l10n.battleModeSuddenDesc;
    }
  }
}

class _BattleContent extends StatelessWidget {
  const _BattleContent({
    required this.l10n,
    required this.bottomInset,
    required this.home,
    required this.onlinePulseLine,
    required this.modes,
    required this.modeIndex,
    required this.onMode,
    required this.selectedCategoryId,
    required this.onPickCategory,
    required this.onFindMatch,
    required this.onInviteFriend,
    required this.modeLabel,
    required this.modeDesc,
  });

  final AppLocalizations l10n;
  final double bottomInset;
  final HomeState home;
  final String onlinePulseLine;
  final List<_BattleModeData> modes;
  final int modeIndex;
  final ValueChanged<int> onMode;
  final String? selectedCategoryId;
  final ValueChanged<String?> onPickCategory;
  final VoidCallback onFindMatch;
  final VoidCallback onInviteFriend;
  final String Function(AppLocalizations l10n, _BattleModeData m) modeLabel;
  final String Function(AppLocalizations l10n, _BattleModeData m) modeDesc;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Text(
                      l10n.battleArenaSubtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: QuizGalaxyTokens.textMuted,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: <Widget>[
                        Text(
                          '●',
                          style: TextStyle(
                            fontSize: 10,
                            color: QuizGalaxyTokens.green,
                            shadows: <Shadow>[
                              Shadow(color: QuizGalaxyTokens.green.withValues(alpha: 0.6), blurRadius: 6),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            onlinePulseLine,
                            style: GoogleFonts.exo2(
                              fontSize: 12,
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
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  l10n.battleSelectModeLabel,
                  style: GoogleFonts.exo2(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: QuizGalaxyTokens.textMuted,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.92,
                  ),
                  itemCount: modes.length,
                  itemBuilder: (BuildContext context, int i) {
                    final _BattleModeData m = modes[i];
                    final bool sel = i == modeIndex;
                    return _ModeCard(
                      data: m,
                      selected: sel,
                      title: modeLabel(l10n, m),
                      desc: modeDesc(l10n, m),
                      maxXp: _battleMaxXpForModeIndex(i),
                      l10n: l10n,
                      onTap: () => onMode(i),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
                child: Text(
                  l10n.battleChooseSubject,
                  style: GoogleFonts.exo2(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: QuizGalaxyTokens.textMuted,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _SubjectChips(
                  home: home,
                  selectedId: selectedCategoryId,
                  onPick: onPickCategory,
                  l10n: l10n,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: Text(
                  l10n.battleRewardsSectionTitle,
                  style: GoogleFonts.exo2(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: QuizGalaxyTokens.textMuted,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: QuizGalaxyTokens.glassFill,
                    border: Border.all(color: QuizGalaxyTokens.glassBorder),
                  ),
                  child: Text(
                    l10n.battleXpEarnUpTo(
                      _battleMaxXpForModeIndex(modeIndex),
                      AppConstants.quizScorePerCorrect,
                    ),
                    style: const TextStyle(fontSize: 12, height: 1.4, color: QuizGalaxyTokens.textMuted),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(
                  l10n.battleFriendsTitle,
                  style: GoogleFonts.exo2(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: QuizGalaxyTokens.textMuted,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white.withValues(alpha: 0.03),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text(
                        l10n.battleFriendInviteBlurb,
                        style: const TextStyle(fontSize: 12, height: 1.4, color: QuizGalaxyTokens.textMuted),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: onInviteFriend,
                        icon: const Icon(Icons.group_add_outlined, size: 18),
                        label: Text(l10n.battleInviteFriendCta),
                      ),
                    ],
                  ),
                ),
              ),
              if (home is HomeLoading) ...<Widget>[
                const SizedBox(height: 24),
                const Center(child: CircularProgressIndicator(strokeWidth: 2)),
              ],
              if (home is HomeError) ...<Widget>[
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingMd),
                  child: Text(
                    (home as HomeError).message,
                    style: const TextStyle(color: QuizGalaxyTokens.textMuted),
                  ),
                ),
              ],
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 12 + bottomInset),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onFindMatch,
              borderRadius: BorderRadius.circular(40),
              child: Ink(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  gradient: const LinearGradient(
                    colors: <Color>[Color(0xFF9D174D), QuizGalaxyTokens.pink, Color(0xFFF43F5E)],
                  ),
                  boxShadow: <BoxShadow>[
                    BoxShadow(color: QuizGalaxyTokens.pink.withValues(alpha: 0.45), blurRadius: 22),
                  ],
                ),
                child: Center(
                  child: Text(
                    l10n.battleFindMatch,
                    style: GoogleFonts.exo2(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.data,
    required this.selected,
    required this.title,
    required this.desc,
    required this.maxXp,
    required this.l10n,
    required this.onTap,
  });

  final _BattleModeData data;
  final bool selected;
  final String title;
  final String desc;
  final int maxXp;
  final AppLocalizations l10n;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final _ModeStyle st = _modeStyle(data.tone, selected);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: QuizGalaxyTokens.glassFill,
            border: Border.all(color: st.border, width: 1.5),
            boxShadow: selected
                ? <BoxShadow>[
                    BoxShadow(color: st.glow.withValues(alpha: 0.25), blurRadius: 20),
                  ]
                : null,
          ),
          child: Stack(
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(data.icon, textAlign: TextAlign.center, style: const TextStyle(fontSize: 32, height: 1)),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.exo2(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    desc,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: const TextStyle(fontSize: 10, height: 1.35, color: QuizGalaxyTokens.textMuted),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.battleModeXpUpTo(maxXp),
                    textAlign: TextAlign.center,
                    style: GoogleFonts.exo2(fontSize: 11, fontWeight: FontWeight.w700, color: st.accent),
                  ),
                ],
              ),
              Positioned(
                top: 0,
                right: 0,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: selected ? 1 : 0,
                  child: Container(
                    width: 20,
                    height: 20,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: <Color>[QuizGalaxyTokens.green, Color(0xFF059669)],
                      ),
                    ),
                    child: const Text('✓', style: TextStyle(fontSize: 10, color: Colors.white)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModeStyle {
  const _ModeStyle({required this.border, required this.glow, required this.accent});
  final Color border;
  final Color glow;
  final Color accent;
}

_ModeStyle _modeStyle(_ModeTone tone, bool selected) {
  if (!selected) {
    return const _ModeStyle(
      border: QuizGalaxyTokens.glassBorder,
      glow: Colors.transparent,
      accent: QuizGalaxyTokens.textMuted,
    );
  }
  switch (tone) {
    case _ModeTone.red:
      return _ModeStyle(
        border: QuizGalaxyTokens.pink.withValues(alpha: 0.7),
        glow: QuizGalaxyTokens.pink,
        accent: QuizGalaxyTokens.pink,
      );
    case _ModeTone.blue:
      return _ModeStyle(
        border: QuizGalaxyTokens.cyan.withValues(alpha: 0.7),
        glow: QuizGalaxyTokens.cyan,
        accent: QuizGalaxyTokens.cyan,
      );
    case _ModeTone.gold:
      return _ModeStyle(
        border: QuizGalaxyTokens.gold.withValues(alpha: 0.7),
        glow: QuizGalaxyTokens.gold,
        accent: QuizGalaxyTokens.gold,
      );
    case _ModeTone.purple:
      return _ModeStyle(
        border: QuizGalaxyTokens.purple.withValues(alpha: 0.7),
        glow: QuizGalaxyTokens.purple,
        accent: const Color(0xFFA855F7),
      );
  }
}

class _SubjectChips extends StatelessWidget {
  const _SubjectChips({
    required this.home,
    required this.selectedId,
    required this.onPick,
    required this.l10n,
  });

  final HomeState home;
  final String? selectedId;
  final ValueChanged<String?> onPick;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    if (home is HomeLoading || home is HomeInitial) {
      return Text(l10n.battleCategoriesLoading, style: const TextStyle(color: QuizGalaxyTokens.textMuted));
    }
    if (home is HomeError) {
      return Text(
        (home as HomeError).message,
        style: const TextStyle(color: QuizGalaxyTokens.textMuted, fontSize: 12),
      );
    }
    final HomeLoaded loaded = home as HomeLoaded;
    final List<CategoryEntity> cats = loaded.categories;
    if (cats.isEmpty) {
      return Text(l10n.noCategories, style: const TextStyle(color: QuizGalaxyTokens.textMuted));
    }
    final List<Widget> chips = <Widget>[];
    int i = 0;
    for (final CategoryEntity c in cats) {
      final bool picked = selectedId == c.id;
      chips.add(
        _SubjectChip(
          label: c.title,
          icon: Icon(CategoryVisual.icon(c.id), size: 14, color: picked ? Colors.white : QuizGalaxyTokens.textMuted),
          picked: picked,
          toneIndex: i % 6,
          onTap: () => onPick(c.id),
        ),
      );
      i++;
    }
    chips.add(
      _SubjectChip(
        label: l10n.battleSubjectRandom,
        icon: const Text('🎲', style: TextStyle(fontSize: 13)),
        picked: selectedId == null,
        toneIndex: 0,
        onTap: () => onPick(null),
      ),
    );
    return Wrap(spacing: 8, runSpacing: 8, children: chips);
  }
}

class _SubjectChip extends StatelessWidget {
  const _SubjectChip({
    required this.label,
    required this.icon,
    required this.picked,
    required this.toneIndex,
    required this.onTap,
  });

  final String label;
  final Widget icon;
  final bool picked;
  final int toneIndex;
  final VoidCallback onTap;

  Color _pickedBorder() {
    const List<Color> borders = <Color>[
      Color(0xB310B981),
      Color(0xB306B6D4),
      Color(0xB3EF4444),
      Color(0xB3F59E0B),
      Color(0xB37C3AED),
      Color(0xB3EC4899),
    ];
    return borders[toneIndex % borders.length];
  }

  Color _pickedBg() {
    const List<Color> fills = <Color>[
      Color(0x3310B981),
      Color(0x3306B6D4),
      Color(0x33EF4444),
      Color(0x33F59E0B),
      Color(0x337C3AED),
      Color(0x33EC4899),
    ];
    return fills[toneIndex % fills.length];
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: picked ? _pickedBg() : QuizGalaxyTokens.glassFill,
            border: Border.all(color: picked ? _pickedBorder() : QuizGalaxyTokens.glassBorder, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              icon,
              const SizedBox(width: 6),
              Text(
                label,
                style: GoogleFonts.exo2(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: picked ? Colors.white : QuizGalaxyTokens.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MatchmakingPanel extends StatefulWidget {
  const _MatchmakingPanel({
    required this.l10n,
    required this.onlineCount,
    required this.inviteOpponentName,
    required this.onCancel,
  });

  final AppLocalizations l10n;
  final int onlineCount;
  final String? inviteOpponentName;
  final VoidCallback onCancel;

  @override
  State<_MatchmakingPanel> createState() => _MatchmakingPanelState();
}

class _MatchmakingPanelState extends State<_MatchmakingPanel> {
  int _secondsRemaining = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.inviteOpponentName != null) {
      _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
        if (!mounted) return;
        setState(() {
          if (_secondsRemaining > 0) {
            _secondsRemaining--;
          } else {
            _timer?.cancel();
            widget.onCancel();
            final String friendName = widget.inviteOpponentName ?? 'Friend';
            showGalaxySnackBar(context, '$friendName did not join the battle. Try again later!');
          }
        });
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isInvite = widget.inviteOpponentName != null;
    final String title = isInvite
        ? 'Challenging ${widget.inviteOpponentName}...'
        : widget.l10n.battleFindingTitle;
    final String subtitle = isInvite
        ? 'Waiting for them to join... (${_secondsRemaining}s)'
        : widget.l10n.battleFindingSub(widget.onlineCount);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const SizedBox(
            width: 70,
            height: 70,
            child: CircularProgressIndicator(
              strokeWidth: 4,
              color: QuizGalaxyTokens.pink,
              backgroundColor: Color(0x1AFFFFFF),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: GoogleFonts.exo2(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, color: QuizGalaxyTokens.textMuted),
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: widget.onCancel,
            child: Text(widget.l10n.battleCancel),
          ),
        ],
      ),
    );
  }
}
