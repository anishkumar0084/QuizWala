import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_primary_button.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';

/// Branded empty / error panel — glass card on galaxy backgrounds.
class GalaxyStatePanel extends StatelessWidget {
  const GalaxyStatePanel({
    super.key,
    this.iconKind,
    this.emoji,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.actionVariant = GalaxyButtonVariant.primary,
    this.iconColor,
  }) : assert(iconKind != null || emoji != null, 'Provide iconKind or emoji');

  final GalaxyIconKind? iconKind;
  final String? emoji;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final GalaxyButtonVariant actionVariant;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final Color accent = iconColor ?? QuizGalaxyTokens.purpleLight;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingLg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
              border: Border.all(color: QuizGalaxyTokens.glassBorder, width: 1.5),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[
                  Colors.white.withValues(alpha: 0.13),
                  QuizGalaxyTokens.glassFill,
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (iconKind != null)
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: accent.withValues(alpha: 0.15),
                        border: Border.all(color: accent.withValues(alpha: 0.35)),
                      ),
                      alignment: Alignment.center,
                      child: GalaxyIcon(kind: iconKind!, size: 28, color: accent),
                    )
                  else
                    Text(emoji!, style: const TextStyle(fontSize: 48, height: 1)),
                  const SizedBox(height: AppDimensions.paddingMd),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.exo2(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                      color: QuizGalaxyTokens.textPrimary,
                    ),
                  ),
                  if (actionLabel != null && onAction != null) ...<Widget>[
                    const SizedBox(height: AppDimensions.paddingLg),
                    GalaxyPrimaryButton(
                      label: actionLabel!,
                      onPressed: onAction,
                      variant: actionVariant,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
