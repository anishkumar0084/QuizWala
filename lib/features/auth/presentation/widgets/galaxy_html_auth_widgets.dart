import 'dart:ui';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_primary_button.dart';

/// Auth / onboarding CTA — [GalaxyButtonVariant.auth] (purple → pink).
class GalaxyHtmlCtaButton extends StatelessWidget {
  const GalaxyHtmlCtaButton({super.key, required this.label, this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return GalaxyPrimaryButton(
      label: label,
      onPressed: onPressed,
      variant: GalaxyButtonVariant.auth,
    );
  }
}

/// HTML `.btn-social` — outlined glass row.
const String _googleSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48">
  <path fill="#EA4335" d="M24 9.5c3.54 0 6.71 1.22 9.21 3.6l6.85-6.85C35.9 2.38 30.47 0 24 0 14.62 0 6.51 5.38 2.56 13.22l7.98 6.19C12.43 13.72 17.74 9.5 24 9.5z"/>
  <path fill="#4285F4" d="M46.98 24.55c0-1.57-.15-3.09-.38-4.55H24v9.02h12.94c-.58 2.96-2.26 5.48-4.78 7.18l7.73 6c4.51-4.18 7.09-10.36 7.09-17.65z"/>
  <path fill="#FBBC05" d="M10.53 28.59c-.48-1.45-.76-2.99-.76-4.59s.27-3.14.76-4.59l-7.98-6.19C.92 16.46 0 20.12 0 24c0 3.88.92 7.54 2.56 10.78l7.97-6.19z"/>
  <path fill="#34A853" d="M24 48c6.48 0 11.93-2.13 15.89-5.81l-7.73-6c-2.15 1.45-4.92 2.3-8.16 2.3-6.26 0-11.57-4.22-13.47-9.91l-7.98 6.19C6.51 42.62 14.62 48 24 48z"/>
  <path fill="none" d="M0 0h48v48H0z"/>
</svg>
''';

class GalaxyHtmlSocialButton extends StatefulWidget {
  const GalaxyHtmlSocialButton({super.key, required this.label, this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  State<GalaxyHtmlSocialButton> createState() => _GalaxyHtmlSocialButtonState();
}

class _GalaxyHtmlSocialButtonState extends State<GalaxyHtmlSocialButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    String textLabel = widget.label.trim();
    if (textLabel.isNotEmpty && textLabel.runes.first > 127) {
      final int firstRune = textLabel.runes.first;
      String emojiIcon = String.fromCharCode(firstRune);
      if (textLabel.runes.length > 1 && textLabel.runes.elementAt(1) > 127) {
         emojiIcon += String.fromCharCode(textLabel.runes.elementAt(1));
      }
      textLabel = textLabel.replaceFirst(emojiIcon, '').trim();
    }

    return Material(
      color: Colors.transparent,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: MouseRegion(
            onEnter: (_) => setState(() => _isHovered = true),
            onExit: (_) => setState(() => _isHovered = false),
            child: InkWell(
              onTap: widget.onPressed,
              borderRadius: BorderRadius.circular(14),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.2), width: 1.5),
                  color: Colors.white.withValues(alpha: _isHovered ? 0.15 : 0.1),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    SvgPicture.string(_googleSvg, width: 20, height: 20),
                    const SizedBox(width: 10),
                    Text(
                      textLabel,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// HTML `.divider-row` + `.divider-txt`.
class GalaxyHtmlDividerRow extends StatelessWidget {
  const GalaxyHtmlDividerRow({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: <Widget>[
          Expanded(child: Container(height: 1, color: Colors.white.withValues(alpha: 0.1))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.white70,
              ),
            ),
          ),
          Expanded(child: Container(height: 1, color: Colors.white.withValues(alpha: 0.1))),
        ],
      ),
    );
  }
}

/// HTML `.inp` + emoji `.inp-icon` — glass field (no label, hint only).
class GalaxyHtmlGlassField extends StatelessWidget {
  const GalaxyHtmlGlassField({
    super.key,
    this.controller,
    required this.emoji,
    required this.hint,
    this.obscure = false,
    this.keyboardType,
  });

  final TextEditingController? controller;
  final String emoji;
  final String hint;
  final bool obscure;
  final TextInputType? keyboardType;

  static const TextStyle _valueStyle = TextStyle(
    color: Colors.white,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  @override
  Widget build(BuildContext context) {
    final OutlineInputBorder border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.15), width: 1.0),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: TextField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          style: _valueStyle,
          cursorColor: QuizGalaxyTokens.cyan,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.12),
            hintText: hint,
            hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontWeight: FontWeight.w500, fontSize: 14),
            prefixIcon: SizedBox(
              width: 48,
              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 16)),
              ),
            ),
            prefixIconConstraints: const BoxConstraints(minWidth: 48, maxWidth: 48, minHeight: 48),
            contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            enabledBorder: border,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: QuizGalaxyTokens.cyan, width: 1.5),
            ),
            border: border,
          ),
        ),
      ),
    );
  }
}

/// “Welcome to ” + gradient [brand] on one visual line (HTML `.login-title`).
class GalaxyHtmlBrandHeadline extends StatelessWidget {
  const GalaxyHtmlBrandHeadline({super.key, required this.prefix, required this.brand});

  final String prefix;
  final String brand;

  @override
  Widget build(BuildContext context) {
    const TextStyle base = TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.5,
      height: 1.2,
      color: Colors.white,
    );
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.center,
      runAlignment: WrapAlignment.center,
      spacing: 0,
      runSpacing: 4,
      children: <Widget>[
        Text(prefix, style: base, textAlign: TextAlign.center),
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (Rect bounds) {
            return AppGradients.ctaPurplePink.createShader(
              Rect.fromLTWH(0, 0, bounds.width > 1 ? bounds.width : 200, bounds.height > 1 ? bounds.height : 32),
            );
          },
          child: Text(brand, style: base),
        ),
      ],
    );
  }
}

/// “Join ” + gradient brand (signup hero).
/// Glass row + emoji + target-exam dropdown (signup / profile-style).
class GalaxyHtmlExamDropdown extends StatelessWidget {
  const GalaxyHtmlExamDropdown({
    super.key,
    required this.value,
    required this.onChanged,
    required this.hint,
    required this.items,
  });

  final String value;
  final ValueChanged<String?> onChanged;
  final String hint;
  final List<DropdownMenuItem<String>> items;

  @override
  Widget build(BuildContext context) {
    final OutlineInputBorder border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.15), width: 1.0),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: DropdownButtonFormField<String>(
          key: ValueKey<String>('exam_$value'),
          initialValue: value,
          onChanged: onChanged,
          dropdownColor: QuizGalaxyTokens.bg0,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.12),
            hintText: hint,
            hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontWeight: FontWeight.w500, fontSize: 14),
            prefixIcon: const SizedBox(
              width: 48,
              child: Center(child: Text('🎯', style: TextStyle(fontSize: 16))),
            ),
            prefixIconConstraints: const BoxConstraints(minWidth: 48, maxWidth: 48, minHeight: 48),
            contentPadding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            enabledBorder: border,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: QuizGalaxyTokens.cyan, width: 1.5),
            ),
            border: border,
          ),
          items: items,
        ),
      ),
    );
  }
}

class GalaxyHtmlJoinHeadline extends StatelessWidget {
  const GalaxyHtmlJoinHeadline({super.key, required this.prefix, required this.brand});

  final String prefix;
  final String brand;

  @override
  Widget build(BuildContext context) {
    const TextStyle base = TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.5,
      height: 1.2,
      color: Colors.white,
    );
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.center,
      runAlignment: WrapAlignment.center,
      spacing: 0,
      runSpacing: 4,
      children: <Widget>[
        Text(prefix, style: base),
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (Rect bounds) {
            return AppGradients.ctaPurplePink.createShader(
              Rect.fromLTWH(0, 0, bounds.width > 1 ? bounds.width : 200, bounds.height > 1 ? bounds.height : 28),
            );
          },
          child: Text(brand, style: base),
        ),
      ],
    );
  }
}
