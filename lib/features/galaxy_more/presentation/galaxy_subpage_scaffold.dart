import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_shell_background.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

/// Shared chrome for full-screen routes under `/home/*` (HTML full-screen pages).
class GalaxySubpageScaffold extends StatelessWidget {
  const GalaxySubpageScaffold({
    super.key,
    required this.title,
    required this.body,
    this.actions,
  });

  final String title;
  final Widget body;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: GalaxyShellBackground(
        child: SafeArea(
          bottom: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(6, 4, 8, 8),
                child: SizedBox(
                  height: 48,
                  child: Stack(
                    alignment: Alignment.center,
                    children: <Widget>[
                      Positioned(
                        left: 0,
                        child: IconButton(
                          onPressed: () => context.pop(),
                          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: QuizGalaxyTokens.textPrimary, size: 20),
                          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 48),
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.exo2(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: QuizGalaxyTokens.textPrimary,
                          ),
                        ),
                      ),
                      if (actions != null)
                        Positioned(
                          right: 0,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: actions!,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppDimensions.gutterGalaxy,
                    0,
                    AppDimensions.gutterGalaxy,
                    0,
                  ),
                  child: body,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Glass panel used on static galaxy pages.
class GalaxyMoreGlassCard extends StatelessWidget {
  const GalaxyMoreGlassCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
        color: QuizGalaxyTokens.glassFill,
        border: Border.all(color: QuizGalaxyTokens.glassBorder),
      ),
      child: child,
    );
  }
}
