import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

class OnboardingHtmlSlideData {
  const OnboardingHtmlSlideData({
    required this.emoji,
    required this.titleLine1,
    required this.titleAccent,
    required this.body,
  });

  final String emoji;
  final String titleLine1;
  final String titleAccent;
  final String body;
}

/// HTML `.ob-slide` — big emoji, two-line title with gradient accent, dim body.
class OnboardingHtmlSlidePage extends StatelessWidget {
  const OnboardingHtmlSlidePage({
    super.key,
    required this.data,
    required this.pageIndex,
  });

  final OnboardingHtmlSlideData data;
  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    const TextStyle titleBase = TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.w900,
      height: 1.2,
      color: QuizGalaxyTokens.textPrimary,
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 120),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            data.emoji,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 90, height: 1),
          )
              .animate(key: ValueKey<int>(pageIndex))
              .fadeIn(duration: 350.ms)
              .slideY(begin: 0.04, end: 0, curve: Curves.easeOutCubic, duration: 500.ms),
          const SizedBox(height: 24),
          Text(
            data.titleLine1,
            textAlign: TextAlign.center,
            style: titleBase,
          ).animate(key: ValueKey<String>('l1$pageIndex')).fadeIn(delay: 60.ms, duration: 280.ms),
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (Rect bounds) {
              return AppGradients.ctaPurplePink.createShader(
                Rect.fromLTWH(0, 0, bounds.width > 1 ? bounds.width : 280, bounds.height > 1 ? bounds.height : 36),
              );
            },
            child: Text(
              data.titleAccent,
              textAlign: TextAlign.center,
              style: titleBase,
            ),
          ).animate(key: ValueKey<String>('ac$pageIndex')).fadeIn(delay: 100.ms, duration: 300.ms),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 300),
            child: Text(
              data.body,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                height: 1.7,
                color: QuizGalaxyTokens.textMuted,
              ),
            ),
          ).animate(key: ValueKey<String>('b$pageIndex')).fadeIn(delay: 160.ms, duration: 320.ms),
        ],
      ),
    );
  }
}
