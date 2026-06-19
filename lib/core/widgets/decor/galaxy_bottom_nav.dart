import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';

/// Frosted bottom bar (HTML `.nav`) — safe-area aware, no paint overlap into body.
///
/// Center battle mode: [items] length **4**; center slot is primary battle CTA
/// with label (no negative offset, so scroll content is never covered).
class GalaxyBottomNav extends StatelessWidget {
  const GalaxyBottomNav({
    super.key,
    required this.currentIndex,
    required this.onSelect,
    required this.items,
    this.centerBattle,
    this.centerBattleSelected = false,
    this.battleLabel = 'BATTLE',
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;
  final List<GalaxyBottomNavItem> items;
  final VoidCallback? centerBattle;
  final bool centerBattleSelected;
  final String battleLabel;

  @override
  Widget build(BuildContext context) {
    assert(
      centerBattle == null || items.length == 3 || items.length == 4,
      'GalaxyBottomNav center mode expects 3 or 4 items',
    );
    return Material(
      color: Colors.transparent,
      elevation: 0,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[
                  QuizGalaxyTokens.bg0.withValues(alpha: 0.88),
                  QuizGalaxyTokens.bg0.withValues(alpha: 0.97),
                ],
              ),
              border: Border(
                top: BorderSide(color: QuizGalaxyTokens.purple.withValues(alpha: 0.35), width: 1),
              ),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.35),
                  blurRadius: 24,
                  offset: const Offset(0, -6),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              minimum: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(6, 8, 6, 6),
                child: centerBattle != null
                    ? _FiveSlotRow(
                        currentIndex: currentIndex,
                        centerBattleSelected: centerBattleSelected,
                        onSelect: onSelect,
                        items: items,
                        onCenter: centerBattle!,
                        battleLabel: battleLabel,
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: List<Widget>.generate(items.length, (int i) {
                          final GalaxyBottomNavItem e = items[i];
                          final bool on = i == currentIndex;
                          return Expanded(
                            child: _NavTile(
                              icon: e.icon,
                              label: e.label,
                              selected: on,
                              badge: e.badge,
                              onTap: () {
                                HapticFeedback.selectionClick();
                                onSelect(i);
                              },
                            ),
                          );
                        }),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FiveSlotRow extends StatelessWidget {
  const _FiveSlotRow({
    required this.currentIndex,
    required this.centerBattleSelected,
    required this.onSelect,
    required this.items,
    required this.onCenter,
    required this.battleLabel,
  });

  final int currentIndex;
  final bool centerBattleSelected;
  final ValueChanged<int> onSelect;
  final List<GalaxyBottomNavItem> items;
  final VoidCallback onCenter;
  final String battleLabel;

  @override
  Widget build(BuildContext context) {
    if (items.length == 3) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          Expanded(
                            child: _NavTile(
                              icon: items[0].icon,
              label: items[0].label,
              selected: !centerBattleSelected && currentIndex == 0,
              badge: items[0].badge,
              onTap: () {
                HapticFeedback.selectionClick();
                onSelect(0);
              },
            ),
          ),
          Expanded(
            child: _NavTile(
              icon: items[1].icon,
              label: items[1].label,
              selected: !centerBattleSelected && currentIndex == 1,
              badge: items[1].badge,
              onTap: () {
                HapticFeedback.selectionClick();
                onSelect(1);
              },
            ),
          ),
          _NavCenterBattle(
            label: battleLabel,
            selected: centerBattleSelected,
            onTap: onCenter,
          ),
          Expanded(
            child: _NavTile(
              icon: items[2].icon,
              label: items[2].label,
              selected: !centerBattleSelected && currentIndex == 2,
              badge: items[2].badge,
              onTap: () {
                HapticFeedback.selectionClick();
                onSelect(2);
              },
            ),
          ),
        ],
      );
    }
    assert(items.length == 4, 'GalaxyBottomNav center mode expects 4 items');
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        Expanded(
                            child: _NavTile(
                              icon: items[0].icon,
            label: items[0].label,
            selected: !centerBattleSelected && currentIndex == 0,
            badge: items[0].badge,
            onTap: () {
              HapticFeedback.selectionClick();
              onSelect(0);
            },
          ),
        ),
        Expanded(
          child: _NavTile(
            icon: items[1].icon,
            label: items[1].label,
            selected: !centerBattleSelected && currentIndex == 1,
            badge: items[1].badge,
            onTap: () {
              HapticFeedback.selectionClick();
              onSelect(1);
            },
          ),
        ),
        _NavCenterBattle(
          label: battleLabel,
          selected: centerBattleSelected,
          onTap: onCenter,
        ),
        Expanded(
          child: _NavTile(
            icon: items[2].icon,
            label: items[2].label,
            selected: !centerBattleSelected && currentIndex == 2,
            badge: items[2].badge,
            onTap: () {
              HapticFeedback.selectionClick();
              onSelect(2);
            },
          ),
        ),
        Expanded(
          child: _NavTile(
            icon: items[3].icon,
            label: items[3].label,
            selected: !centerBattleSelected && currentIndex == 3,
            badge: items[3].badge,
            onTap: () {
              HapticFeedback.selectionClick();
              onSelect(3);
            },
          ),
        ),
      ],
    );
  }
}

/// Center CTA — same vertical footprint as side tiles (no overlap into body).
class _NavCenterBattle extends StatelessWidget {
  const _NavCenterBattle({
    required this.onTap,
    required this.label,
    this.selected = false,
  });

  final VoidCallback onTap;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            HapticFeedback.mediumImpact();
            onTap();
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: <Color>[QuizGalaxyTokens.gold, QuizGalaxyTokens.red],
                    ),
                    border: Border.all(
                      color: selected ? QuizGalaxyTokens.cyan : QuizGalaxyTokens.bg0,
                      width: selected ? 3 : 2.5,
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: QuizGalaxyTokens.gold.withValues(alpha: selected ? 0.55 : 0.42),
                        blurRadius: selected ? 18 : 14,
                        spreadRadius: 0,
                      ),
                      if (selected)
                        BoxShadow(
                          color: QuizGalaxyTokens.cyan.withValues(alpha: 0.28),
                          blurRadius: 10,
                        ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: GalaxyNavIcon(
                    kind: GalaxyNavIconKind.battle,
                    selected: selected,
                    size: 26,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  label.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.rajdhani(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                    color: selected ? QuizGalaxyTokens.cyan : QuizGalaxyTokens.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GalaxyBottomNavItem {
  const GalaxyBottomNavItem({
    required this.icon,
    required this.label,
    this.badge,
  });

  final GalaxyNavIconKind icon;
  final String label;
  final int? badge;
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.badge,
  });

  final GalaxyNavIconKind icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int? badge;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Ink(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: selected ? QuizGalaxyTokens.purple.withValues(alpha: 0.14) : null,
          ),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: <Widget>[
              Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  GalaxyNavIcon(kind: icon, selected: selected, size: 24),
                  const SizedBox(height: 3),
                  Text(
                    label.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.rajdhani(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                      color: selected ? QuizGalaxyTokens.cyan : QuizGalaxyTokens.textMuted,
                    ),
                  ),
                ],
              ),
              if (badge != null && badge! > 0)
                Positioned(
                  top: -2,
                  right: 4,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      color: QuizGalaxyTokens.red,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: QuizGalaxyTokens.bg0, width: 1.5),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      badge! > 99 ? '99+' : '$badge',
                      style: GoogleFonts.exo2(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: QuizGalaxyTokens.textPrimary,
                      ),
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
