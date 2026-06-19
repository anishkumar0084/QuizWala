import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/category_visual.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/features/home/domain/entities/category_entity.dart';
import 'package:nebula_quiz_ai/features/home/presentation/widgets/subject_start_sheet.dart';

/// Category tile — glass card with accent icon badge (HTML home category feel).
class CategoryCardWidget extends StatelessWidget {
  const CategoryCardWidget({super.key, required this.category});

  final CategoryEntity category;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final List<Color> g = CategoryVisual.gradientColors(category.id);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          unawaited(showSubjectStartSheet(context: context, category: category));
        },
        borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
            border: Border.all(
              color: g[0].withValues(alpha: 0.28),
              width: 1.5,
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[
                Colors.white.withValues(alpha: 0.1),
                QuizGalaxyTokens.glassFill,
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingSm + 2),
                  decoration: BoxDecoration(
                    gradient: CategoryVisual.gradient(category.id),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: g[0].withValues(alpha: 0.35),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(CategoryVisual.icon(category.id), color: Colors.white, size: AppDimensions.iconLg),
                ),
                const Spacer(),
                Text(
                  category.title,
                  style: GoogleFonts.exo2(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                    color: Colors.white,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppDimensions.paddingXs),
                Text(
                  l10n.questionCountLabel(category.questionCount),
                  style: GoogleFonts.rajdhani(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: QuizGalaxyTokens.textMuted,
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingSm),
                Row(
                  children: <Widget>[
                    Text(
                      l10n.startQuiz,
                      style: GoogleFonts.exo2(
                        fontSize: 12,
                        color: g[0],
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.3,
                      ),
                    ),
                    Icon(Icons.arrow_forward_rounded, size: 16, color: g[0]),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(duration: 240.ms).slideY(begin: 0.06, end: 0, curve: Curves.easeOutCubic);
  }
}
