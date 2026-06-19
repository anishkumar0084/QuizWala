import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

/// Dismissible glass banner for home nudges (profile, announcements).
class GalaxyNoticeBanner extends StatelessWidget {
  const GalaxyNoticeBanner({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    required this.onTap,
    required this.onDismiss,
    this.actionLabel,
    this.onAction,
    this.dismissTooltip,
    this.accent = QuizGalaxyTokens.purple,
  });

  final IconData icon;
  final String title;
  final String body;
  final VoidCallback? onTap;
  final VoidCallback onDismiss;
  final String? actionLabel;
  final VoidCallback? onAction;
  final String? dismissTooltip;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.gutterGalaxy,
        0,
        AppDimensions.gutterGalaxy,
        AppDimensions.paddingSm,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
              border: Border.all(color: accent.withValues(alpha: 0.35), width: 1.5),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[
                  accent.withValues(alpha: 0.16),
                  QuizGalaxyTokens.glassFill,
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                left: AppDimensions.paddingSm + 2,
                top: AppDimensions.paddingSm,
                bottom: AppDimensions.paddingSm,
              ),
              child: Row(
                children: <Widget>[
                  Icon(icon, color: accent, size: 22),
                  const SizedBox(width: AppDimensions.paddingSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.exo2(
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                            color: QuizGalaxyTokens.textPrimary,
                          ),
                        ),
                        if (body.isNotEmpty)
                          Text(
                            body,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.rajdhani(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: QuizGalaxyTokens.textMuted,
                              height: 1.25,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (actionLabel != null && onAction != null)
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: accent,
                        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingSm),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: onAction,
                      child: Text(
                        actionLabel!,
                        style: GoogleFonts.exo2(fontSize: 12, fontWeight: FontWeight.w700),
                      ),
                    ),
                  IconButton(
                    onPressed: onDismiss,
                    icon: const Icon(Icons.close_rounded, size: 20),
                    tooltip: dismissTooltip,
                    color: QuizGalaxyTokens.textMuted,
                    constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
