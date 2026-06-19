import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_notice_banner.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Dismissible hint to open Profile when the display name looks like a placeholder.
class ProfileCompletionBanner extends ConsumerStatefulWidget {
  const ProfileCompletionBanner({super.key});

  static const Duration _snooze = Duration(days: 7);

  @override
  ConsumerState<ProfileCompletionBanner> createState() => _ProfileCompletionBannerState();
}

class _ProfileCompletionBannerState extends ConsumerState<ProfileCompletionBanner> {
  bool _prefsLoaded = false;
  bool _snoozed = false;
  bool _wasVisible = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadPrefs());
  }

  Future<void> _loadPrefs() async {
    final SharedPreferences prefs = ref.read(sharedPreferencesProvider);
    final int until = prefs.getInt(StorageKeys.profileNudgeHiddenUntilMs) ?? 0;
    final bool snoozed = DateTime.now().millisecondsSinceEpoch < until;
    if (mounted) {
      setState(() {
        _snoozed = snoozed;
        _prefsLoaded = true;
      });
    }
  }

  Future<void> _dismiss() async {
    final SharedPreferences prefs = ref.read(sharedPreferencesProvider);
    final int until = DateTime.now().add(ProfileCompletionBanner._snooze).millisecondsSinceEpoch;
    await prefs.setInt(StorageKeys.profileNudgeHiddenUntilMs, until);
    unawaited(ref.read(analyticsServiceProvider).logProfileNudgeAction(action: 'dismiss'));
    if (mounted) {
      setState(() => _snoozed = true);
    }
  }

  void _openProfile(BuildContext context) {
    unawaited(ref.read(analyticsServiceProvider).logProfileNudgeAction(action: 'open_profile'));
    context.push('/home/profile');
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AuthState auth = ref.watch(authNotifierProvider);
    if (!_prefsLoaded || _snoozed) {
      _wasVisible = false;
      return const SizedBox.shrink();
    }
    if (auth is! AuthAuthenticated || !auth.user.wantsProfileNudge) {
      _wasVisible = false;
      return const SizedBox.shrink();
    }
    if (!_wasVisible) {
      _wasVisible = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        unawaited(ref.read(analyticsServiceProvider).logProfileNudgeShown());
      });
    }
    return GalaxyNoticeBanner(
      icon: Icons.badge_outlined,
      title: l10n.profileNudgeTitle,
      body: l10n.profileNudgeBody,
      actionLabel: l10n.profileNudgeCta,
      dismissTooltip: l10n.cancel,
      accent: QuizGalaxyTokens.purpleLight,
      onTap: () => _openProfile(context),
      onAction: () => _openProfile(context),
      onDismiss: _dismiss,
    );
  }
}
