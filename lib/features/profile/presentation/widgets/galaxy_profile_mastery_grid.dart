import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/category_stat_entity.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// HTML `.mastery-card` + `.subj-grid` — 2-column skill bars from [weakCategories].
class GalaxyProfileMasteryGrid extends StatelessWidget {
  const GalaxyProfileMasteryGrid({
    super.key,
    required this.items,
    required this.onSeeFullReport,
  });

  final List<CategoryStatEntity> items;
  final VoidCallback onSeeFullReport;

  Color _barColor(double accuracy) {
    if (accuracy >= 75) {
      return QuizGalaxyTokens.green;
    }
    if (accuracy >= 55) {
      return QuizGalaxyTokens.cyan;
    }
    if (accuracy >= 40) {
      return QuizGalaxyTokens.gold;
    }
    return QuizGalaxyTokens.red;
  }

  LinearGradient _barGradient(Color c) {
    return LinearGradient(
      colors: <Color>[c.withValues(alpha: 0.85), c],
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsets.fromLTRB(
        AppDimensions.gutterGalaxy,
        0,
        AppDimensions.gutterGalaxy,
        14,
      ),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
        color: QuizGalaxyTokens.glassFill,
        border: Border.all(color: QuizGalaxyTokens.glassBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                l10n.profileMasteryCardHead,
                style: GoogleFonts.exo2(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: QuizGalaxyTokens.textPrimary,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: onSeeFullReport,
                child: Text(
                  l10n.profileMasteryFullReport,
                  style: GoogleFonts.exo2(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: QuizGalaxyTokens.cyan,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (items.isEmpty)
            Text(
              l10n.profilePracticeFocusEmpty,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: QuizGalaxyTokens.textMuted,
                  ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                mainAxisExtent: 64,
              ),
              itemCount: items.length.clamp(0, 6),
              itemBuilder: (BuildContext context, int index) {
                final CategoryStatEntity e = items[index];
                final String name = (e.categoryName != null && e.categoryName!.isNotEmpty)
                    ? e.categoryName!
                    : l10n.profilePracticeFocusUnknownCategory;
                final double pct = e.accuracy.clamp(0, 100);
                final Color barC = _barColor(pct);
                return Material(
                  color: const Color(0x33000000),
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      HapticFeedback.lightImpact();
                      final String d = e.suggestedDifficulty;
                      context.push('/home/quiz/${e.categoryId}?difficulty=$d');
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Expanded(
                                child: Text(
                                  name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: QuizGalaxyTokens.textPrimary,
                                  ),
                                ),
                              ),
                              Text(
                                '${pct.toStringAsFixed(0)}%',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: barC,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: SizedBox(
                              height: 5,
                              child: Stack(
                                children: <Widget>[
                                  Container(color: Colors.white.withValues(alpha: 0.08)),
                                  FractionallySizedBox(
                                    widthFactor: pct / 100,
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(gradient: _barGradient(barC)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
