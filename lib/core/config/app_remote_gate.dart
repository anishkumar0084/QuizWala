import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/core/config/app_version_check.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_primary_button.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_shell_background.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// Blocks the UI for maintenance or a forced app update (admin panel → remote config).
class AppRemoteGate extends ConsumerStatefulWidget {
  const AppRemoteGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<AppRemoteGate> createState() => _AppRemoteGateState();
}

class _AppRemoteGateState extends ConsumerState<AppRemoteGate> {
  String? _appVersion;
  bool _refreshing = false;

  @override
  void initState() {
    super.initState();
    unawaited(_loadVersion());
  }

  Future<void> _loadVersion() async {
    final PackageInfo info = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() => _appVersion = info.version);
    }
  }

  Future<void> _retryConfig() async {
    if (_refreshing) {
      return;
    }
    setState(() => _refreshing = true);
    final AdRuntimeConfig cfg = ref.read(adRuntimeConfigProvider);
    await cfg.refreshFromApi(ref.read(apiClientProvider));
    if (mounted) {
      setState(() => _refreshing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AdRuntimeConfig cfg = ref.watch(adRuntimeConfigProvider);
    final String minVersion = minVersionForPlatform(
      android: cfg.minAppVersionAndroid,
      ios: cfg.minAppVersionIos,
    );
    final bool forceUpdate = _appVersion != null &&
        isAppVersionBelowMinimum(
          currentVersion: _appVersion!,
          minVersion: minVersion,
        );

    if (forceUpdate) {
      return _GateScaffold(
        icon: Icons.system_update_alt_rounded,
        title: AppLocalizations.of(context).forceUpdateTitle,
        body: AppLocalizations.of(context).forceUpdateBody,
        primaryLabel: cfg.forceUpdateUrl.trim().isNotEmpty
            ? AppLocalizations.of(context).forceUpdateOpenLink
            : null,
        onPrimary: cfg.forceUpdateUrl.trim().isNotEmpty
            ? () => _copyUpdateLink(context, cfg.forceUpdateUrl.trim())
            : null,
      );
    }

    if (cfg.maintenanceMode) {
      final String message = cfg.maintenanceMessage.trim();
      return _GateScaffold(
        icon: Icons.construction_rounded,
        title: AppLocalizations.of(context).maintenanceTitle,
        body: message.isNotEmpty ? message : AppLocalizations.of(context).maintenanceBody,
        primaryLabel: AppLocalizations.of(context).maintenanceRetry,
        onPrimary: _refreshing ? null : () => unawaited(_retryConfig()),
        busy: _refreshing,
      );
    }

    return widget.child;
  }

  Future<void> _copyUpdateLink(BuildContext context, String url) async {
    final Uri? uri = Uri.tryParse(url);
    if (uri != null) {
      try {
        final bool launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
        if (launched) return;
      } on Object {
        // Fallback to clipboard copy below
      }
    }
    await Clipboard.setData(ClipboardData(text: url));
    if (context.mounted) {
      showGalaxySnackBar(context, AppLocalizations.of(context).forceUpdateLinkCopied);
    }
  }
}

class _GateScaffold extends StatelessWidget {
  const _GateScaffold({
    required this.icon,
    required this.title,
    required this.body,
    this.primaryLabel,
    this.onPrimary,
    this.busy = false,
  });

  final IconData icon;
  final String title;
  final String body;
  final String? primaryLabel;
  final VoidCallback? onPrimary;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return GalaxyShellBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
                    color: QuizGalaxyTokens.glassFill,
                    border: Border.all(color: QuizGalaxyTokens.glassBorder, width: 1.5),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: <Color>[
                        QuizGalaxyTokens.purple.withValues(alpha: 0.14),
                        QuizGalaxyTokens.glassFill,
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Container(
                        width: 72,
                        height: 72,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppGradients.ctaPurplePink,
                          boxShadow: <BoxShadow>[
                            BoxShadow(
                              color: QuizGalaxyTokens.purple.withValues(alpha: 0.35),
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        child: Icon(icon, size: 36, color: QuizGalaxyTokens.textPrimary),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.exo2(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: QuizGalaxyTokens.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        body,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.rajdhani(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          height: 1.45,
                          color: QuizGalaxyTokens.textMuted,
                        ),
                      ),
                      if (primaryLabel != null && onPrimary != null) ...<Widget>[
                        const SizedBox(height: 28),
                        GalaxyPrimaryButton(
                          label: primaryLabel!,
                          loading: busy,
                          onPressed: busy ? null : onPrimary,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
