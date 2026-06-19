import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_state_panel.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';

class QwErrorWidget extends StatelessWidget {
  const QwErrorWidget({
    super.key,
    required this.message,
    this.onRetry,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return GalaxyStatePanel(
      iconKind: GalaxyIconKind.alert,
      iconColor: QuizGalaxyTokens.red,
      message: message,
      actionLabel: onRetry != null ? l10n.retry.toUpperCase() : null,
      onAction: onRetry,
    );
  }
}
