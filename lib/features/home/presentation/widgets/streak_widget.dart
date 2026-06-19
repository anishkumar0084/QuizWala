import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';

class StreakWidget extends StatelessWidget {
  const StreakWidget({super.key, required this.streak});

  final int streak;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMd,
        vertical: AppDimensions.paddingSm + 2,
      ),
      decoration: BoxDecoration(
        gradient: AppGradients.streakFire,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: const Color(0xFFFF6B6B).withValues(alpha: 0.35),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Icon(Icons.local_fire_department_rounded, color: Colors.white, size: AppDimensions.iconMd + 2),
          const SizedBox(width: AppDimensions.paddingSm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                '$streak',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  height: 1,
                ),
              ),
              Text(
                l10n.streakLabel,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Colors.white.withValues(alpha: 0.92),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 280.ms).scale(begin: const Offset(0.94, 0.94), curve: Curves.easeOutBack);
  }
}
