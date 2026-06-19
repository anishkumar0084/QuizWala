import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

/// Unified SVG icon set for nav + in-app UI (single visual language).
enum GalaxyIconKind {
  home,
  leaderboard,
  quests,
  profile,
  battle,
  heart,
  heartOutline,
  gift,
  fire,
  notification,
  bolt,
  book,
  alert,
  spark,
  trophy,
}

class GalaxyIcon extends StatelessWidget {
  const GalaxyIcon({
    super.key,
    required this.kind,
    required this.color,
    this.size = 24,
    this.glow = false,
  });

  final GalaxyIconKind kind;
  final Color color;
  final double size;
  final bool glow;

  @override
  Widget build(BuildContext context) {
    final Widget icon = SvgPicture.string(
      _svgFor(kind),
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
    if (!glow) {
      return icon;
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        boxShadow: <BoxShadow>[
          BoxShadow(color: color.withValues(alpha: 0.45), blurRadius: 10),
        ],
      ),
      child: icon,
    );
  }

  static String _svgFor(GalaxyIconKind kind) {
    switch (kind) {
      case GalaxyIconKind.home:
        return _homeSvg;
      case GalaxyIconKind.leaderboard:
      case GalaxyIconKind.trophy:
        return _trophySvg;
      case GalaxyIconKind.quests:
        return _questsSvg;
      case GalaxyIconKind.profile:
        return _profileSvg;
      case GalaxyIconKind.battle:
        return _battleSvg;
      case GalaxyIconKind.heart:
        return _heartSvg;
      case GalaxyIconKind.heartOutline:
        return _heartOutlineSvg;
      case GalaxyIconKind.gift:
        return _giftSvg;
      case GalaxyIconKind.fire:
        return _fireSvg;
      case GalaxyIconKind.notification:
        return _notificationSvg;
      case GalaxyIconKind.bolt:
        return _boltSvg;
      case GalaxyIconKind.book:
        return _bookSvg;
      case GalaxyIconKind.alert:
        return _alertSvg;
      case GalaxyIconKind.spark:
        return _sparkSvg;
    }
  }

  static const String _homeSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="M12 3.2 4.5 9.4V20h5.2v-6.8h4.6V20H19.5V9.4L12 3.2zm0 2.3 5.5 4.4V18h-2.3v-6.8H8.8V18H6.5v-8.1L12 5.5z"/>
</svg>''';

  static const String _trophySvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="M7 4h10v2.2c0 2.1 1.2 3.9 3 4.8V14H4v-3c1.8-.9 3-2.7 3-4.8V4zm2 2v.2c0 2.4-1.4 4.5-3.6 5.5V12h3.6V6H9zm6 0v6h3.6v-.3C16.4 10.7 15 8.6 15 6.2V6h-2zM8 15h8v1.5c0 1.4-1.1 2.5-2.5 2.5h-3C9.1 19 8 17.9 8 16.5V15z"/>
</svg>''';

  static const String _questsSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="M12 2.5c-2.8 0-5 2.2-5 5 0 1.9 1.1 3.6 2.7 4.4L9 18.5h6l-.7-6.6c1.6-.8 2.7-2.5 2.7-4.4 0-2.8-2.2-5-5-5zm-3 5c0-1.7 1.3-3 3-3s3 1.3 3 3-1.3 3-3 3-3-1.3-3-3zm1.2 8.5h3.6l.4 3.5H9.8l.4-3.5z"/>
</svg>''';

  static const String _profileSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="M12 12c2.5 0 4.5-2 4.5-4.5S14.5 3 12 3 7.5 5 7.5 7.5 9.5 12 12 12zm0 2c-3 0-9 1.5-9 4.5V21h18v-2.5C21 15.5 15 14 12 14z"/>
</svg>''';

  static const String _battleSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="M4 20 8.5 15.5l-1.8-1.8L2.2 18.7 4 20zm15.8 0 1.8-1.8-4.5-4.5-1.8 1.8L19.8 20zM9.2 6.8 7 9l5 5 2.2-2.2-5-5zm5.6 0-5 5 2.2 2.2 5-5-2.2-2.2zM14 3l3 3-2 2-3-3 2-2zM10 3 8 5l3 3 2-2-3-3z"/>
</svg>''';

  static const String _heartSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="M12 21s-6.7-4.4-9.2-8.3C.9 9.8 2.5 6 6.2 6c2 0 3.2 1.2 3.8 2.2.6-1 1.8-2.2 3.8-2.2 3.7 0 5.3 3.8 3.4 6.7C18.7 16.6 12 21 12 21z"/>
</svg>''';

  static const String _heartOutlineSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="M12 19.5S5 14.8 5 10.2 7.5 7 9.5 7c1.4 0 2.2.8 2.5 1.5.3-.7 1.1-1.5 2.5-1.5 2 0 4.5 2.8 4.5 7.2S12 19.5 12 19.5zm0-2.2c2.8-2.4 4.5-4.6 4.5-7.1 0-2.5-1.5-4.2-3-4.2-.9 0-1.5.5-1.9 1.2l-.6 1-.6-1C10.1 5.5 9.5 5 8.5 5 7 5 5.5 6.7 5.5 9.2c0 2.5 1.7 4.7 4.5 7.1h2z"/>
</svg>''';

  static const String _giftSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="M20 7h-1.2c.4-.6.6-1.3.6-2 0-1.7-1.3-3-3-3-1 0-1.9.5-2.5 1.3C13.3 2.5 12.4 2 11.4 2c-1.7 0-3 1.3-3 3 0 .7.2 1.4.6 2H4v3h16V7zM9.4 4.5c.6 0 1 .4 1.3 1H8.1c.3-.6.7-1 1.3-1zm3 0c.6 0 1 .4 1.3 1h-2.6c.3-.6.7-1 1.3-1zM4 11v9h6v-9H4zm10 0v9h6v-9h-6z"/>
</svg>''';

  static const String _fireSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="M12 22c3.5-2.5 6-5.5 6-9.5 0-2.2-1-4.2-2.5-5.5C15 8.5 14 10 12 12c-1-2.5-2.5-4.5-4-5.5-1.2 1-2 2.5-2 4.5 0 1.5.5 3 1.5 4.2C8.5 17 10 19 12 22z"/>
</svg>''';

  static const String _notificationSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="M12 22a2.5 2.5 0 0 0 2.5-2.5h-5A2.5 2.5 0 0 0 12 22zm6.5-6V11c0-3.1-2-5.7-4.8-6.6V3.5a1.2 1.2 0 1 0-2.4 0V4.4C8.3 5.3 6.3 7.9 6.3 11v5l-1.8 1.8V19h17.4v-1.2L20.5 16z"/>
</svg>''';

  static const String _boltSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="M13 2 4 14h7l-1 8 9-12h-7l1-8z"/>
</svg>''';

  static const String _bookSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="M6 4h11a2 2 0 0 1 2 2v13.5a1.5 1.5 0 0 0-2.2-1.3L14 19l-2.8 1.2a1.5 1.5 0 0 1-1.2 0L7 19a1.5 1.5 0 0 0-1.2 0L4 20.2V6a2 2 0 0 1 2-2zm0 2v11.8l1-.5a1.5 1.5 0 0 1 1.2 0l2.8 1.2 2.8-1.2a1.5 1.5 0 0 1 1.2 0l1 .5V6H6z"/>
</svg>''';

  static const String _alertSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="M12 2 1 21h22L12 2zm0 4.5 7.5 13.5h-15L12 6.5zM11 10v5h2v-5h-2zm0 7v2h2v-2h-2z"/>
</svg>''';

  static const String _sparkSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#FFFFFF">
  <path d="m12 2 1.8 5.5L19 9.3l-5.2 1.8L12 16.5 10.2 11 5 9.3l5.2-1.8L12 2zm0 8.5 1 3 3 1-3 1-1 3-1-3-3-1 3-1 1-3z"/>
</svg>''';
}

/// Nav wrapper — selected tab gets cyan + glow.
typedef GalaxyNavIconKind = GalaxyIconKind;

class GalaxyNavIcon extends StatelessWidget {
  const GalaxyNavIcon({
    super.key,
    required this.kind,
    required this.selected,
    this.size = 24,
    this.color,
  });

  final GalaxyNavIconKind kind;
  final bool selected;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return GalaxyIcon(
      kind: kind,
      size: size,
      color: color ?? (selected ? QuizGalaxyTokens.cyan : QuizGalaxyTokens.textMuted),
      glow: selected && color == null,
    );
  }
}
