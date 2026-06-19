import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_glass_card.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/category_stat_entity.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

class PracticeFocusSection extends StatelessWidget {
  const PracticeFocusSection({
    super.key,
    required this.items,
    this.showTapHint = true,
    this.itemLimit,
    this.showSeeAllInProfile = false,
  });

  final List<CategoryStatEntity> items;
  final bool showTapHint;
  final int? itemLimit;
  final bool showSeeAllInProfile;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final List<CategoryStatEntity> source = items;
    final int? limit = itemLimit;
    final List<CategoryStatEntity> visible =
        limit == null ? source : source.take(limit).toList();
    final bool showSeeAll =
        showSeeAllInProfile && limit != null && source.length > limit;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          l10n.profilePracticeFocusTitle,
          style: GoogleFonts.exo2(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: QuizGalaxyTokens.textPrimary,
          ),
        ),
        const SizedBox(height: AppDimensions.paddingXs),
        Text(
          l10n.profilePracticeFocusSubtitle,
          style: GoogleFonts.rajdhani(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: QuizGalaxyTokens.textMuted,
            height: 1.35,
          ),
        ),
        if (showTapHint) ...<Widget>[
          const SizedBox(height: AppDimensions.paddingXs),
          Text(
            l10n.profilePracticeFocusTapHint,
            style: GoogleFonts.rajdhani(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: QuizGalaxyTokens.cyan,
            ),
          ),
        ],
        const SizedBox(height: AppDimensions.paddingSm),
        GalaxyGlassCard(
          margin: EdgeInsets.zero,
          padding: const EdgeInsets.all(AppDimensions.paddingSm),
          child: source.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(AppDimensions.paddingSm),
                  child: Text(
                    l10n.profilePracticeFocusEmpty,
                    style: GoogleFonts.rajdhani(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: QuizGalaxyTokens.textMuted,
                    ),
                  ),
                )
              : Column(
                  children: visible.map((CategoryStatEntity e) {
                    final String name = (e.categoryName != null && e.categoryName!.isNotEmpty)
                        ? e.categoryName!
                        : l10n.profilePracticeFocusUnknownCategory;
                    final double normalized = (e.accuracy / 100).clamp(0.0, 1.0);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppDimensions.paddingXs),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                          onTap: () {
                            HapticFeedback.lightImpact();
                            final String d = e.suggestedDifficulty;
                            context.push('/home/quiz/${e.categoryId}?difficulty=$d');
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppDimensions.paddingSm,
                              vertical: AppDimensions.paddingSm,
                            ),
                            child: Column(
                              children: <Widget>[
                                Row(
                                  children: <Widget>[
                                    Expanded(
                                      child: Text(
                                        name,
                                        style: GoogleFonts.exo2(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: QuizGalaxyTokens.textPrimary,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: AppDimensions.paddingSm),
                                    Text(
                                      l10n.profilePracticeFocusAccuracy(e.accuracy.toStringAsFixed(0)),
                                      style: GoogleFonts.exo2(
                                        fontSize: 12,
                                        color: QuizGalaxyTokens.cyan,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const Icon(
                                      Icons.chevron_right_rounded,
                                      color: QuizGalaxyTokens.textMuted,
                                      size: 22,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: AppDimensions.paddingSm),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                                  child: SizedBox(
                                    height: 6,
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: <Widget>[
                                        ColoredBox(color: Colors.white.withValues(alpha: 0.1)),
                                        FractionallySizedBox(
                                          alignment: Alignment.centerLeft,
                                          widthFactor: normalized,
                                          child: const DecoratedBox(
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: <Color>[
                                                  QuizGalaxyTokens.purple,
                                                  QuizGalaxyTokens.cyan,
                                                ],
                                              ),
                                            ),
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
                      ),
                    );
                  }).toList(),
                ),
        ),
        if (showSeeAll)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => context.push('/home/profile'),
              child: Text(
                l10n.homePracticeFocusSeeAll,
                style: GoogleFonts.exo2(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: QuizGalaxyTokens.cyan,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
