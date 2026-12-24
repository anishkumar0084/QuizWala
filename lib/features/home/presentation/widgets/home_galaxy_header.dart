import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:nebula_quiz_ai/app/theme/app_colors.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_xp_bar.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/constants/feature_flags.dart';
import 'package:nebula_quiz_ai/core/notifications/notification_inbox_notifier.dart';
import 'package:nebula_quiz_ai/core/notifications/stored_push_notification.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';

/// HTML `.header` — avatar, welcome + XP bar, notif + points chip.
class HomeGalaxyHeader extends ConsumerWidget {
  const HomeGalaxyHeader({super.key});

  static String _initials(String fullName) {
    final List<String> parts =
        fullName.trim().split(RegExp(r'\s+')).where((String s) => s.isNotEmpty).toList();
    if (parts.isEmpty) {
      return '?';
    }
    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    }
    return '${parts[0].substring(0, 1)}${parts[1].substring(0, 1)}'.toUpperCase();
  }

  static String _firstName(String fullName) {
    final String t = fullName.trim();
    if (t.isEmpty) {
      return '';
    }
    return t.split(RegExp(r'\s+')).first;
  }

  /// Rough level from total score (placeholder until profile XP API lands).
  static int _levelFromScore(int score) {
    return (1 + (score / 800).floor()).clamp(1, 99);
  }

  static int _nextXpGoal(int score) {
    const int step = 500;
    final int next = ((score ~/ step) + 1) * step;
    return next < score + step ? next : score + step;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AuthState auth = ref.watch(authNotifierProvider);
    final List<StoredPushNotification> inbox = ref.watch(notificationInboxNotifierProvider);
    final int unread = inbox.where((StoredPushNotification e) => !e.read).length;
    final NumberFormat nf = NumberFormat.decimalPattern();

    final int score = auth is AuthAuthenticated ? auth.user.totalScore : 0;
    final int goal = _nextXpGoal(score);
    final double xpFrac = goal <= 0 ? 0 : (score / goal).clamp(0.0, 1.0);
    final int level = _levelFromScore(score);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.paddingMd,
        12,
        AppDimensions.paddingMd,
        12,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _AvatarWithLevel(
            initials: auth is AuthAuthenticated ? _initials(auth.user.name) : '?',
            level: level,
            avatarUrl: auth is AuthAuthenticated ? auth.user.avatar : null,
            onTap: () {
              HapticFeedback.lightImpact();
              if (auth is AuthAuthenticated) {
                context.push('/home/profile');
              } else {
                context.push('/login');
              }
            },
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                if (auth is AuthAuthenticated)
                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.exo2(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        height: 1.2,
                      ),
                      children: <InlineSpan>[
                        TextSpan(text: '${l10n.loginTitle}, '),
                        TextSpan(
                          text: '${_firstName(auth.user.name)}!',
                          style: const TextStyle(color: QuizGalaxyTokens.purpleLight),
                        ),
                        const TextSpan(text: ' 👋'),
                      ],
                    ),
                  )
                else
                  Text(
                    '${l10n.loginTitle}! 👋',
                    style: GoogleFonts.exo2(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                const SizedBox(height: 4),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: GalaxyXpBar(progress: xpFrac),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      auth is AuthAuthenticated ? '${nf.format(score)} / ${nf.format(goal)} XP' : '— XP',
                      style: GoogleFonts.rajdhani(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: QuizGalaxyTokens.textMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (FeatureFlags.globalSearchEnabled ||
                      ref.watch(adRuntimeConfigProvider).globalSearchEnabled) ...<Widget>[
                    _HeaderIconCircle(
                      icon: Icons.search_rounded,
                      onTap: () {
                        HapticFeedback.lightImpact();
                        context.push('/home/search');
                      },
                    ),
                    const SizedBox(width: 8),
                  ],
                  _NotifButton(
                    unread: unread,
                    onTap: () {
                      HapticFeedback.lightImpact();
                      context.push('/home/notifications');
                    },
                  ),
                ],
              ),
              const SizedBox(height: 6),
              if (auth is AuthAuthenticated)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: QuizGalaxyTokens.gold.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: QuizGalaxyTokens.gold.withValues(alpha: 0.4), width: 1.5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const GalaxyIcon(kind: GalaxyIconKind.fire, size: 14, color: QuizGalaxyTokens.gold),
                      const SizedBox(width: 5),
                      Text(
                        nf.format(score),
                        style: GoogleFonts.exo2(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: QuizGalaxyTokens.gold,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AvatarWithLevel extends StatelessWidget {
  const _AvatarWithLevel({
    required this.initials,
    required this.level,
    required this.onTap,
    this.avatarUrl,
  });

  final String initials;
  final int level;
  final VoidCallback onTap;
  final String? avatarUrl;

  @override
  Widget build(BuildContext context) {
    final bool hasAvatar = avatarUrl != null && avatarUrl!.trim().startsWith('http');
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Container(
            width: 50,
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: hasAvatar ? null : const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[QuizGalaxyTokens.purple, QuizGalaxyTokens.pink],
              ),
              border: Border.all(color: QuizGalaxyTokens.pink.withValues(alpha: 0.6), width: 2.5),
              image: hasAvatar
                  ? DecorationImage(
                      image: CachedNetworkImageProvider(avatarUrl!.trim()),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: hasAvatar
                ? const SizedBox.shrink()
                : Text(
                    initials,
                    style: GoogleFonts.exo2(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
          ),
          Positioned(
            bottom: -5,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: <Color>[QuizGalaxyTokens.gold, QuizGalaxyTokens.red],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: QuizGalaxyTokens.bg0, width: 1.5),
                ),
                child: Text(
                  'LV.$level',
                  style: GoogleFonts.exo2(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: QuizGalaxyTokens.textPrimary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderIconCircle extends StatelessWidget {
  const _HeaderIconCircle({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Ink(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: QuizGalaxyTokens.glassFill,
            border: Border.all(color: QuizGalaxyTokens.glassBorder),
          ),
          child: Icon(icon, size: 18, color: Colors.white.withValues(alpha: 0.92)),
        ),
      ),
    );
  }
}

class _NotifButton extends StatelessWidget {
  const _NotifButton({required this.unread, required this.onTap});

  final int unread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Ink(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: QuizGalaxyTokens.glassFill,
            border: Border.all(color: QuizGalaxyTokens.glassBorder),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: <Widget>[
              GalaxyIcon(
                kind: GalaxyIconKind.notification,
                size: 18,
                color: Colors.white.withValues(alpha: 0.92),
              ),
              if (unread > 0)
                Positioned(
                  top: 4,
                  right: 4,
                  child: Container(
                    width: 9,
                    height: 9,
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                      border: Border.all(color: QuizGalaxyTokens.bg0, width: 1.5),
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
