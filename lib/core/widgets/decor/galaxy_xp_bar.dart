import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

/// HTML `.xp-bar` + shine sweep animation.
class GalaxyXpBar extends StatefulWidget {
  const GalaxyXpBar({
    super.key,
    required this.progress,
    this.height = 6,
  });

  final double progress;
  final double height;

  @override
  State<GalaxyXpBar> createState() => _GalaxyXpBarState();
}

class _GalaxyXpBarState extends State<GalaxyXpBar> with SingleTickerProviderStateMixin {
  late final AnimationController _shine;

  @override
  void initState() {
    super.initState();
    _shine = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();
  }

  @override
  void dispose() {
    _shine.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        height: widget.height,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: widget.progress.clamp(0, 1)),
          duration: QuizGalaxyTokens.barFill,
          curve: Curves.easeOutCubic,
          builder: (BuildContext _, double v, Widget? __) {
            return Stack(
              fit: StackFit.expand,
              children: <Widget>[
                Container(color: Colors.white.withValues(alpha: 0.1)),
                FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: v,
                  child: Stack(
                    fit: StackFit.expand,
                    clipBehavior: Clip.hardEdge,
                    children: <Widget>[
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: <Color>[QuizGalaxyTokens.purple, QuizGalaxyTokens.cyan],
                          ),
                        ),
                      ),
                      AnimatedBuilder(
                        animation: _shine,
                        builder: (BuildContext context, Widget? child) {
                          return FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: 0.35,
                            child: Transform.translate(
                              offset: Offset(_shine.value * 280 - 80, 0),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: <Color>[
                                      Colors.white.withValues(alpha: 0),
                                      Colors.white.withValues(alpha: 0.35),
                                      Colors.white.withValues(alpha: 0),
                                    ],
                                  ),
                                ),
                                child: const SizedBox.expand(),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
