import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_primary_button.dart';

enum QwButtonVariant { primary, secondary, text }

/// App-wide action button — delegates to [GalaxyPrimaryButton].
class QwButton extends StatelessWidget {
  const QwButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = QwButtonVariant.primary,
    this.loading = false,
    this.enabled = true,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final QwButtonVariant variant;
  final bool loading;
  final bool enabled;
  final bool expand;

  static GalaxyButtonVariant _mapVariant(QwButtonVariant v) {
    switch (v) {
      case QwButtonVariant.primary:
        return GalaxyButtonVariant.primary;
      case QwButtonVariant.secondary:
        return GalaxyButtonVariant.secondary;
      case QwButtonVariant.text:
        return GalaxyButtonVariant.text;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool effective = enabled && !loading && onPressed != null;
    return GalaxyPrimaryButton(
      label: label,
      onPressed: onPressed,
      variant: _mapVariant(variant),
      loading: loading,
      enabled: enabled,
      expand: expand,
    )
        .animate(target: effective ? 1 : 0)
        .scale(
          begin: const Offset(1, 1),
          end: const Offset(0.98, 0.98),
          duration: 90.ms,
        );
  }
}
