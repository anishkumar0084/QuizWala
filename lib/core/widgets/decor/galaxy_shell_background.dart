import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

/// HTML `.app` shell — gradient canvas + soft radial orbs (`.app::before/::after`).
class GalaxyShellBackground extends StatelessWidget {
  const GalaxyShellBackground({
    super.key,
    required this.child,
    this.gradient = AppGradients.galaxyAppShell,
    this.showOrbs = true,
  });

  final Widget child;
  final Gradient gradient;
  final bool showOrbs;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(gradient: gradient),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          if (showOrbs) ..._orbs(context),
          child,
        ],
      ),
    );
  }

  static List<Widget> _orbs(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
  return <Widget>[
      Positioned(
        top: -100,
        right: -80,
        child: _RadialOrb(
          diameter: 350,
          color: QuizGalaxyTokens.purple.withValues(alpha: 0.18),
        ),
      ),
      Positioned(
        top: size.height * 0.42,
        left: -100,
        child: _RadialOrb(
          diameter: 280,
          color: QuizGalaxyTokens.cyan.withValues(alpha: 0.12),
        ),
      ),
    ];
  }
}

class _RadialOrb extends StatelessWidget {
  const _RadialOrb({required this.diameter, required this.color});

  final double diameter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: <Color>[color, color.withValues(alpha: 0)],
            stops: const <double>[0.0, 0.7],
          ),
        ),
      ),
    );
  }
}
