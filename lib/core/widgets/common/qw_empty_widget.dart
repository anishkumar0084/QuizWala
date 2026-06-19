import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_state_panel.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';

class QwEmptyWidget extends StatelessWidget {
  const QwEmptyWidget({
    super.key,
    required this.message,
    this.iconKind = GalaxyIconKind.book,
  });

  final String message;
  final GalaxyIconKind iconKind;

  @override
  Widget build(BuildContext context) {
    return GalaxyStatePanel(
      iconKind: iconKind,
      iconColor: QuizGalaxyTokens.cyan,
      message: message,
    );
  }
}
