import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_bottom_nav.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';

class HomeShell extends ConsumerWidget {
  const HomeShell({
    super.key,
    required this.child,
    required this.location,
  });

  final Widget child;
  final String location;

  bool _hideNav(String location) {
    final List<String> hiddenRoutes = <String>[
      '/quiz/',
      '/daily-quiz',
      '/friend-quiz',
      '/practice-mistakes',
      '/result',
      '/home/settings',
      '/home/language',
      '/home/stats',
      '/home/shop',
      '/home/achievements',
      '/home/terms',
      '/home/help',
      '/home/subscription',
      '/home/edit-profile',
      '/home/search',
      '/home/notifications',
    ];
    return hiddenRoutes.any((String route) => location.contains(route));
  }

  int _indexForLocation(String location, {required bool questsEnabled}) {
    if (location == '/home/leaderboard' || location.startsWith('/home/leaderboard/')) {
      return 1;
    }
    if (questsEnabled &&
        (location == '/home/quests' || location.startsWith('/home/quests/'))) {
      return 2;
    }
    final List<String> profileRoutes = <String>[
      '/home/profile',
      '/home/settings',
      '/home/language',
      '/home/stats',
      '/home/shop',
      '/home/achievements',
      '/home/terms',
      '/home/help',
      '/home/subscription',
      '/home/edit-profile',
    ];
    if (profileRoutes.any((String r) => location == r || location.startsWith('$r/'))) {
      return questsEnabled ? 3 : 2;
    }
    return 0;
  }

  void _onSelect(BuildContext context, int index, {required bool questsEnabled}) {
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/home/leaderboard');
        break;
      case 2:
        if (questsEnabled) {
          context.go('/home/quests');
        } else {
          context.go('/home/profile');
        }
        break;
      case 3:
        context.go('/home/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final bool hide = _hideNav(location);
    final AdRuntimeConfig cfg = ref.watch(adRuntimeConfigProvider);
    final bool battleEnabled = cfg.battleEnabled;
    final bool questsEnabled = cfg.questsEnabled;
    final int index = _indexForLocation(location, questsEnabled: questsEnabled);
    final bool battleOpen = battleEnabled && location.contains('/battle');

    final List<GalaxyBottomNavItem> items = <GalaxyBottomNavItem>[
      GalaxyBottomNavItem(icon: GalaxyNavIconKind.home, label: l10n.homeTitle),
      GalaxyBottomNavItem(icon: GalaxyNavIconKind.leaderboard, label: l10n.leaderboardTab),
      if (questsEnabled) GalaxyBottomNavItem(icon: GalaxyNavIconKind.quests, label: l10n.questsNavLabel),
      GalaxyBottomNavItem(icon: GalaxyNavIconKind.profile, label: l10n.profileTab),
    ];

    return Material(
      color: QuizGalaxyTokens.bg0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: AnimatedSwitcher(
                  duration: QuizGalaxyTokens.transitionScreen,
                  switchInCurve: QuizGalaxyTokens.screenCurve,
                  switchOutCurve: QuizGalaxyTokens.screenCurve,
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.02, 0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    );
                  },
                  child: KeyedSubtree(
                    key: ValueKey<String>(location),
                    child: child,
                  ),
                ),
              ),
            ),
          ),
          if (!hide)
            Align(
              alignment: Alignment.bottomCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: GalaxyBottomNav(
                  currentIndex: index,
                  centerBattleSelected: battleOpen,
                  centerBattle: battleEnabled ? () => context.go('/home/battle') : null,
                  battleLabel: l10n.navBattleLabel,
                  onSelect: (int i) => _onSelect(context, i, questsEnabled: questsEnabled),
                  items: items,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
