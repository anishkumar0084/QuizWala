import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_achievement_entity.dart';

IconData achievementIconHint(String iconKey) {
  switch (iconKey) {
    case 'bolt':
      return Icons.bolt_rounded;
    case 'local_fire_department':
      return Icons.local_fire_department_rounded;
    case 'science':
      return Icons.science_rounded;
    case 'rocket_launch':
      return Icons.rocket_launch_rounded;
    case 'emoji_events':
      return Icons.emoji_events_rounded;
    case 'school':
    default:
      return Icons.school_rounded;
  }
}

class GalaxyAchievementTiles extends StatelessWidget {
  const GalaxyAchievementTiles({super.key, required this.items});

  final List<ProfileAchievement> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List<Widget>.generate(items.length, (int i) {
        final ProfileAchievement a = items[i];
        final String subtitle = '${a.progress}/${a.target} · ${a.description}';
        return Padding(
          padding: EdgeInsets.only(bottom: i == items.length - 1 ? 0 : AppDimensions.paddingSm),
          child: AchievementTileWidget(
            title: a.title,
            subtitle: subtitle,
            icon: achievementIconHint(a.iconKey),
            highlight: a.unlocked,
          ),
        );
      }),
    );
  }
}

/// Single row styled for Quiz Galaxy glass profile.
class AchievementTileWidget extends StatelessWidget {
  const AchievementTileWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.highlight,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final Color fg = QuizGalaxyTokens.textPrimary.withValues(alpha: highlight ? 1 : 0.82);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        color: QuizGalaxyTokens.glassFill,
        border: Border.all(
          color:
              highlight ? QuizGalaxyTokens.green.withValues(alpha: 0.45) : QuizGalaxyTokens.glassBorder,
        ),
      ),
      padding: const EdgeInsets.all(AppDimensions.paddingMd),
      child: Row(
        children: <Widget>[
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: (highlight ? QuizGalaxyTokens.green : QuizGalaxyTokens.purple).withValues(
                alpha: 0.22,
              ),
              border: Border.all(
                color:
                    (highlight ? QuizGalaxyTokens.green : QuizGalaxyTokens.purple).withValues(alpha: 0.45),
              ),
            ),
            child: Icon(
              icon,
              size: AppDimensions.iconSm + 4,
              color: highlight ? QuizGalaxyTokens.green : QuizGalaxyTokens.textMuted,
            ),
          ),
          const SizedBox(width: AppDimensions.paddingSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: GoogleFonts.exo2(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: fg,
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingXs),
                Text(
                  subtitle,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.35,
                    color: QuizGalaxyTokens.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
