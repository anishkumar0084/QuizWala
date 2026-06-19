import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';

class DailyReminderSwitchTile extends ConsumerStatefulWidget {
  const DailyReminderSwitchTile({super.key});

  @override
  ConsumerState<DailyReminderSwitchTile> createState() => _DailyReminderSwitchTileState();
}

class _DailyReminderSwitchTileState extends ConsumerState<DailyReminderSwitchTile> {
  late bool _on;

  @override
  void initState() {
    super.initState();
    _on = ref.read(dailyReminderServiceProvider).isReminderEnabled;
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb || (!Platform.isAndroid && !Platform.isIOS)) {
      return const SizedBox.shrink();
    }
    final AppLocalizations l10n = AppLocalizations.of(context);
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      title: Text(l10n.dailyReminderSettingTitle),
      subtitle: Text(l10n.dailyReminderSettingSubtitle),
      value: _on,
      onChanged: (bool v) async {
        await ref.read(dailyReminderServiceProvider).setEnabled(v);
        if (mounted) {
          setState(() => _on = v);
        }
      },
    );
  }
}
