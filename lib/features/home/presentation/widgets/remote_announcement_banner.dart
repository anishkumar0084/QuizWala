import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_notice_banner.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Admin-panel announcement shown on home until dismissed for the current config revision.
class RemoteAnnouncementBanner extends ConsumerStatefulWidget {
  const RemoteAnnouncementBanner({super.key});

  @override
  ConsumerState<RemoteAnnouncementBanner> createState() => _RemoteAnnouncementBannerState();
}

class _RemoteAnnouncementBannerState extends ConsumerState<RemoteAnnouncementBanner> {
  bool _loaded = false;
  bool _dismissed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadDismissState());
  }

  Future<void> _loadDismissState() async {
    final AdRuntimeConfig cfg = ref.read(adRuntimeConfigProvider);
    final SharedPreferences prefs = ref.read(sharedPreferencesProvider);
    final String revision = _revisionKey(cfg);
    final String? hidden = prefs.getString(StorageKeys.announcementDismissedRevision);
    if (mounted) {
      setState(() {
        _dismissed = hidden != null && hidden == revision;
        _loaded = true;
      });
    }
  }

  String _revisionKey(AdRuntimeConfig cfg) {
    final String at = cfg.updatedAt ?? '';
    return '$at|${cfg.announcementTitle}|${cfg.announcementBody}';
  }

  Future<void> _dismiss() async {
    final AdRuntimeConfig cfg = ref.read(adRuntimeConfigProvider);
    final SharedPreferences prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(StorageKeys.announcementDismissedRevision, _revisionKey(cfg));
    if (mounted) {
      setState(() => _dismissed = true);
    }
  }

  void _openRoute(BuildContext context, String route) {
    final String trimmed = route.trim();
    if (trimmed.isEmpty) {
      return;
    }
    if (trimmed.startsWith('/')) {
      context.push(trimmed);
      return;
    }
    context.push('/$trimmed');
  }

  @override
  Widget build(BuildContext context) {
    final AdRuntimeConfig cfg = ref.watch(adRuntimeConfigProvider);
    if (!_loaded || _dismissed || !cfg.announcementEnabled) {
      return const SizedBox.shrink();
    }
    final String title = cfg.announcementTitle.trim();
    final String body = cfg.announcementBody.trim();
    if (title.isEmpty && body.isEmpty) {
      return const SizedBox.shrink();
    }
    final String route = cfg.announcementRoute.trim();

    return GalaxyNoticeBanner(
      icon: Icons.campaign_outlined,
      title: title,
      body: body,
      accent: QuizGalaxyTokens.cyan,
      onTap: route.isNotEmpty ? () => _openRoute(context, route) : null,
      onDismiss: _dismiss,
    );
  }
}
