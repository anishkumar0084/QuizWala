import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

/// Visual variants aligned with `quizgalaxy-app.html` CTAs.
enum GalaxyButtonVariant {
  /// `.btn-primary` — purple → cyan + purple glow.
  primary,

  /// `.btn-login` / signup — purple → pink.
  auth,

  /// Glass outline on dark surfaces.
  secondary,

  /// Text-only action.
  text,
}

/// Single source of truth for primary actions across QuizWala.
///
/// HTML `.btn-primary` / `.btn-login`: gradient pill, Exo 2, glow shadow.
class GalaxyPrimaryButton extends StatefulWidget {
  const GalaxyPrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = GalaxyButtonVariant.primary,
    this.loading = false,
    this.enabled = true,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final GalaxyButtonVariant variant;
  final bool loading;
  final bool enabled;
  final bool expand;

  @override
  State<GalaxyPrimaryButton> createState() => _GalaxyPrimaryButtonState();
}

class _GalaxyPrimaryButtonState extends State<GalaxyPrimaryButton> {
  bool _pressed = false;

  bool get _effective => widget.enabled && !widget.loading && widget.onPressed != null;

  static ({String? emoji, String text}) _splitEmojiLabel(String raw) {
    String textLabel = raw.trim();
    String? emojiIcon;

    if (textLabel.isNotEmpty && textLabel.runes.first > 127) {
      final int firstRune = textLabel.runes.first;
      emojiIcon = String.fromCharCode(firstRune);
      if (textLabel.runes.length > 1 && textLabel.runes.elementAt(1) > 127) {
        emojiIcon += String.fromCharCode(textLabel.runes.elementAt(1));
      }

      final int spaceIndex = textLabel.indexOf(' ');
      if (spaceIndex != -1 && spaceIndex <= emojiIcon.length + 2) {
        emojiIcon = textLabel.substring(0, spaceIndex);
        textLabel = textLabel.substring(spaceIndex).trim();
      } else {
        textLabel = textLabel.replaceFirst(emojiIcon, '').trim();
      }
    }

    return (emoji: emojiIcon, text: textLabel);
  }

  Gradient? _gradientForVariant() {
    switch (widget.variant) {
      case GalaxyButtonVariant.primary:
        return AppGradients.heroMesh;
      case GalaxyButtonVariant.auth:
        return AppGradients.ctaPurplePink;
      case GalaxyButtonVariant.secondary:
      case GalaxyButtonVariant.text:
        return null;
    }
  }

  Color _glowColor() {
    switch (widget.variant) {
      case GalaxyButtonVariant.primary:
        return QuizGalaxyTokens.purple;
      case GalaxyButtonVariant.auth:
        return QuizGalaxyTokens.pink;
      case GalaxyButtonVariant.secondary:
        return QuizGalaxyTokens.purpleLight;
      case GalaxyButtonVariant.text:
        return Colors.transparent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final ({String? emoji, String text}) parts = _splitEmojiLabel(widget.label);
    final String displayText = parts.text.isEmpty ? widget.label.trim() : parts.text;
    final Gradient? gradient = _effective ? _gradientForVariant() : null;
    final double lift = _pressed ? 0 : (_effective ? -1 : 0);

    final Widget labelChild = widget.loading
        ? SizedBox(
            height: AppDimensions.iconMd,
            width: AppDimensions.iconMd,
            child: CircularProgressIndicator(
              strokeWidth: AppDimensions.borderThin,
              color: widget.variant == GalaxyButtonVariant.secondary
                  ? QuizGalaxyTokens.purpleLight
                  : Colors.white,
            ),
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (parts.emoji != null) ...<Widget>[
                Text(parts.emoji!, style: const TextStyle(fontSize: 20, height: 1)),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  displayText,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.exo2(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    letterSpacing: widget.variant == GalaxyButtonVariant.text ? 0.2 : 1,
                    height: 1.2,
                    color: _labelColor(),
                  ),
                ),
              ),
            ],
          );

    Widget body;
    switch (widget.variant) {
      case GalaxyButtonVariant.text:
        body = TextButton(
          onPressed: _effective
              ? () {
                  HapticFeedback.selectionClick();
                  widget.onPressed!();
                }
              : null,
          style: TextButton.styleFrom(
            foregroundColor: QuizGalaxyTokens.cyan,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          child: labelChild,
        );
        break;
      case GalaxyButtonVariant.secondary:
        body = Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _effective
                ? () {
                    HapticFeedback.selectionClick();
                    widget.onPressed!();
                  }
                : null,
            borderRadius: BorderRadius.circular(AppDimensions.radiusGalaxyButton),
            child: AnimatedContainer(
              duration: QuizGalaxyTokens.buttonPress,
              curve: QuizGalaxyTokens.screenCurve,
              transform: Matrix4.translationValues(0, lift, 0),
              padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppDimensions.radiusGalaxyButton),
                border: Border.all(
                  color: _effective
                      ? QuizGalaxyTokens.purpleLight.withValues(alpha: 0.75)
                      : QuizGalaxyTokens.glassBorder,
                  width: 1.5,
                ),
                color: QuizGalaxyTokens.glassFill,
              ),
              child: Center(child: labelChild),
            ),
          ),
        );
        break;
      case GalaxyButtonVariant.primary:
      case GalaxyButtonVariant.auth:
        body = Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _effective
                ? () {
                    setState(() => _pressed = false);
                    HapticFeedback.mediumImpact();
                    widget.onPressed!();
                  }
                : null,
            onTapDown: _effective ? (_) => setState(() => _pressed = true) : null,
            onTapCancel: () => setState(() => _pressed = false),
            borderRadius: BorderRadius.circular(AppDimensions.radiusGalaxyButton),
            child: AnimatedContainer(
              duration: QuizGalaxyTokens.buttonPress,
              curve: QuizGalaxyTokens.screenCurve,
              transform: Matrix4.translationValues(0, lift, 0),
              padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppDimensions.radiusGalaxyButton),
                gradient: gradient ??
                    LinearGradient(
                      colors: <Color>[
                        Colors.white.withValues(alpha: 0.1),
                        Colors.white.withValues(alpha: 0.06),
                      ],
                    ),
                boxShadow: _effective && gradient != null
                    ? <BoxShadow>[
                        BoxShadow(
                          color: _glowColor().withValues(alpha: _pressed ? 0.35 : 0.45),
                          blurRadius: _pressed ? 16 : 20,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Center(child: labelChild),
            ),
          ),
        );
        break;
    }

    if (widget.expand) {
      return SizedBox(width: double.infinity, child: body);
    }
    return body;
  }

  Color _labelColor() {
    if (!_effective) {
      return QuizGalaxyTokens.textMuted;
    }
    switch (widget.variant) {
      case GalaxyButtonVariant.text:
        return QuizGalaxyTokens.cyan;
      case GalaxyButtonVariant.secondary:
        return QuizGalaxyTokens.textPrimary;
      case GalaxyButtonVariant.primary:
      case GalaxyButtonVariant.auth:
        return Colors.white;
    }
  }
}
