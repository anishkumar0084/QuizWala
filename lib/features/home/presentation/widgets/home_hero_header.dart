import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/theme/app_colors.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/auth_notifier.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/home/presentation/state/home_state.dart';
import 'package:nebula_quiz_ai/features/home/presentation/home_notifier.dart';

class HomeHeroHeader extends ConsumerWidget {
  const HomeHeroHeader({super.key});

  static String _firstName(String fullName) {
    final String t = fullName.trim();
    if (t.isEmpty) {
      return '';
    }
    return t.split(RegExp(r'\s+')).first;
  }

  static String _timeGreeting(AppLocalizations l10n) {
    final int h = DateTime.now().hour;
    if (h < 12) {
      return l10n.greetingMorning;
    }
    if (h < 17) {
      return l10n.greetingAfternoon;
    }
    return l10n.greetingEvening;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    final AuthState auth = ref.watch(authNotifierProvider);
    final HomeState homeState = ref.watch(homeNotifierProvider);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.paddingMd,
        AppDimensions.paddingSm,
        AppDimensions.paddingMd,
        AppDimensions.paddingMd,
      ),
      decoration: BoxDecoration(
        gradient: AppGradients.heroMesh,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.primary.withValues(alpha: dark ? 0.35 : 0.28),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Builder(
        builder: (BuildContext context) {
          final String greeting = _timeGreeting(l10n);
          final String headline = auth is AuthAuthenticated
              ? l10n.homeWelcomeNamed(greeting, _firstName(auth.user.name))
              : l10n.homeWelcomeGuest(greeting);
          final bool showStats = homeState is HomeLoaded && homeState.categories.isNotEmpty;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    headline,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          height: 1.08,
                        ),
                  ),
                  const SizedBox(height: AppDimensions.paddingXs),
                  Text(
                    l10n.homeSubtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.88),
                          height: 1.22,
                        ),
                  ),
                ],
              ),
              if (showStats) ...<Widget>[
                const SizedBox(height: AppDimensions.paddingSm),
                Wrap(
                  spacing: AppDimensions.paddingSm,
                  runSpacing: AppDimensions.paddingSm,
                  children: <Widget>[
                    if (auth is AuthAuthenticated)
                      _HeroMiniStatChip(
                        icon: Icons.local_fire_department_rounded,
                        title: '${auth.user.streak}',
                        subtitle: l10n.streakLabel,
                      ),
                    _HeroMiniStatChip(
                      icon: Icons.grid_view_rounded,
                      title: l10n.homeHeroCategoriesCount(homeState.categories.length),
                    ),
                  ],
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _HeroMiniStatChip extends StatelessWidget {
  const _HeroMiniStatChip({
    required this.icon,
    required this.title,
    this.subtitle,
  });

  final IconData icon;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 148,
      height: 56,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingSm),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: <Widget>[
          Icon(icon, color: Colors.white.withValues(alpha: 0.95), size: AppDimensions.iconSm + 2),
          const SizedBox(width: AppDimensions.paddingSm),
          Expanded(
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                    ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontWeight: FontWeight.w600,
                      ),
                ),
            ],
          ),
          ),
        ],
      ),
      ),
    );
  }
}
