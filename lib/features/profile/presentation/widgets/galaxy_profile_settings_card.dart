import 'dart:async' show unawaited;
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/app_rating/rate_app_dialog.dart';
import 'package:nebula_quiz_ai/core/constants/feature_flags.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/widgets/logout_confirm_dialog.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// HTML `.settings-card` — notifications (daily reminder), placeholders, logout row.
class GalaxyProfileSettingsCard extends ConsumerStatefulWidget {
  const GalaxyProfileSettingsCard({
    super.key,
    required this.saving,
  });

  final bool saving;

  @override
  ConsumerState<GalaxyProfileSettingsCard> createState() => _GalaxyProfileSettingsCardState();
}

class _GalaxyProfileSettingsCardState extends ConsumerState<GalaxyProfileSettingsCard> {
  bool _soundOn = true;

  @override
  void initState() {
    super.initState();
    _soundOn = ref.read(sharedPreferencesProvider).getBool(StorageKeys.quizSfxEnabled) ?? true;
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final bool mobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);
    final bool shopEnabled = ref.watch(adRuntimeConfigProvider).shopEnabled;
    final bool premiumEnabled = FeatureFlags.premiumSubscriptionEnabled ||
        ref.watch(adRuntimeConfigProvider).premiumSubscriptionEnabled;
    final bool showShopSection = shopEnabled || premiumEnabled;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Section 1: Preferences
        _SettingsSection(
          title: l10n.profileSettingsPreferences,
          children: <Widget>[
            if (mobile) ...<Widget>[
              _GalaxyReminderRow(
                onChanged: (bool v) async {
                  await ref.read(dailyReminderServiceProvider).setEnabled(v);
                  if (mounted) {
                    setState(() {});
                  }
                },
              ),
              const _SettingsDivider(),
            ],
            _GalaxyToggleSetRow(
              emoji: '🔊',
              emojiBg: const Color(0x3306B6D4),
              label: l10n.profileSettingsSound,
              value: _soundOn,
              onChanged: (bool v) async {
                setState(() => _soundOn = v);
                await ref.read(sharedPreferencesProvider).setBool(StorageKeys.quizSfxEnabled, v);
              },
            ),
            const _SettingsDivider(),
            _GalaxyArrowSetRow(
              emoji: '🌐',
              emojiBg: const Color(0x337C3AED),
              label: l10n.profileSettingsLanguage,
              onTap: () => context.push('/home/language'),
            ),
          ],
        ),

        // Section 2: Stats & Progress
        _SettingsSection(
          title: l10n.profileSectionActivity,
          children: <Widget>[
            _GalaxyArrowSetRow(
              emoji: '📈',
              emojiBg: const Color(0x3306B6D4),
              label: l10n.profileSettingsStats,
              onTap: () => context.push('/home/stats'),
            ),
            const _SettingsDivider(),
            _GalaxyArrowSetRow(
              emoji: '🏅',
              emojiBg: const Color(0x33EC4899),
              label: l10n.profileSettingsAchievements,
              onTap: () => context.push('/home/achievements'),
            ),
          ],
        ),

        // Section 3: Shop & Premium
        if (showShopSection) ...<Widget>[
          _SettingsSection(
            title: l10n.profileSectionShopAndPremium,
            children: <Widget>[
              if (shopEnabled)
                _GalaxyArrowSetRow(
                  emoji: '💎',
                  emojiBg: const Color(0x33F59E0B),
                  label: l10n.profileSettingsShop,
                  onTap: () => context.push('/home/shop'),
                ),
              if (shopEnabled && premiumEnabled) const _SettingsDivider(),
              if (premiumEnabled)
                _GalaxyArrowSetRow(
                  emoji: '💳',
                  emojiBg: const Color(0x33A855F7),
                  label: l10n.profileSettingsSubscription,
                  onTap: () => context.push('/home/subscription'),
                ),
            ],
          ),
        ],

        // Section 4: Help & Support
        _SettingsSection(
          title: l10n.profileSettingsHelp,
          children: <Widget>[
            _GalaxyArrowSetRow(
              emoji: '✈️',
              emojiBg: const Color(0x330288D1),
              label: Localizations.localeOf(context).languageCode == 'hi'
                  ? 'ऑफिशियल टेलीग्राम कम्युनिटी'
                  : 'Official Telegram Community',
              onTap: () async {
                final Uri url = Uri.parse(ApiConstants.telegramChannelUrl);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                }
              },
            ),
            const _SettingsDivider(),
            _GalaxyArrowSetRow(
              emoji: '🆘',
              emojiBg: const Color(0x3310B981),
              label: l10n.profileSettingsHelp,
              onTap: () => context.push('/home/help'),
            ),
            const _SettingsDivider(),
            _GalaxyArrowSetRow(
              emoji: '🔒',
              emojiBg: const Color(0x3310B981),
              label: l10n.profileSettingsPrivacy,
              onTap: () async {
                final Uri url = Uri.parse('https://apncodix.com/site/nebulaquiz-ai');
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                }
              },
            ),
            const _SettingsDivider(),
            _GalaxyArrowSetRow(
              emoji: '📤',
              emojiBg: const Color(0x33EC4899),
              label: l10n.profileSettingsShare,
              onTap: () async {
                const String downloadUrl = 'https://apncodix.com/site/nebulaquiz-ai';
                final String shareMessage = '${l10n.shareInviteCopyBody} $downloadUrl';
                await Share.share(shareMessage);
              },
            ),
            const _SettingsDivider(),
            _GalaxyArrowSetRow(
              emoji: '⭐',
              emojiBg: const Color(0x33F59E0B),
              label: l10n.profileSettingsRateApp,
              onTap: () => unawaited(showRateAppDialog(context, ref: ref)),
            ),
          ],
        ),

        // Section 4: Session (Logout)
        _SettingsSection(
          children: <Widget>[
            _GalaxyArrowSetRow(
              emoji: '🚪',
              emojiBg: const Color(0x33EF4444),
              label: l10n.logout,
              labelColor: QuizGalaxyTokens.red,
              onTap: widget.saving
                  ? null
                  : () async {
                      final bool? confirm = await showLogoutConfirmDialog(context);
                      if (confirm == true) {
                        await ref.read(authNotifierProvider.notifier).logout();
                        if (context.mounted) {
                          context.go('/home');
                        }
                      }
                    },
            ),
          ],
        ),
      ],
    );
  }
}

class _GalaxyReminderRow extends ConsumerStatefulWidget {
  const _GalaxyReminderRow({required this.onChanged});

  final Future<void> Function(bool) onChanged;

  @override
  ConsumerState<_GalaxyReminderRow> createState() => _GalaxyReminderRowState();
}

class _GalaxyReminderRowState extends ConsumerState<_GalaxyReminderRow> {
  late bool _on;

  @override
  void initState() {
    super.initState();
    _on = ref.read(dailyReminderServiceProvider).isReminderEnabled;
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return _SetRowChrome(
      child: Row(
        children: <Widget>[
          const _SetEmoji(emoji: '🔔', background: Color(0x337C3AED)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              l10n.notificationsTitle,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: QuizGalaxyTokens.textPrimary,
              ),
            ),
          ),
          _GalaxyPillToggle(
            value: _on,
            onChanged: (bool v) async {
              await widget.onChanged(v);
              if (mounted) {
                setState(() => _on = v);
              }
            },
          ),
        ],
      ),
    );
  }
}

class _GalaxyToggleSetRow extends StatelessWidget {
  const _GalaxyToggleSetRow({
    required this.emoji,
    required this.emojiBg,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String emoji;
  final Color emojiBg;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return _SetRowChrome(
      child: Row(
        children: <Widget>[
          _SetEmoji(emoji: emoji, background: emojiBg),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: QuizGalaxyTokens.textPrimary,
              ),
            ),
          ),
          _GalaxyPillToggle(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _GalaxyArrowSetRow extends StatelessWidget {
  const _GalaxyArrowSetRow({
    required this.emoji,
    required this.emojiBg,
    required this.label,
    this.labelColor,
    this.onTap,
  });

  final String emoji;
  final Color emojiBg;
  final String label;
  final Color? labelColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return _SetRowChrome(
      onTap: onTap,
      child: Row(
        children: <Widget>[
          _SetEmoji(emoji: emoji, background: emojiBg),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: labelColor ?? QuizGalaxyTokens.textPrimary,
              ),
            ),
          ),
          const Text(
            '›',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: QuizGalaxyTokens.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _SetRowChrome extends StatelessWidget {
  const _SetRowChrome({required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: child,
        ),
      ),
    );
  }
}

class _SetEmoji extends StatelessWidget {
  const _SetEmoji({required this.emoji, required this.background});

  final String emoji;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: background,
      ),
      child: Text(emoji, style: const TextStyle(fontSize: 16)),
    );
  }
}

/// HTML `.set-toggle` — gradient track when on.
class _GalaxyPillToggle extends StatelessWidget {
  const _GalaxyPillToggle({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        width: 40,
        height: 22,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: value ? AppGradients.heroMesh : null,
          color: value ? null : Colors.white.withValues(alpha: 0.1),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: value ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
          child: Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({
    this.title,
    required this.children,
  });

  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (title != null && title!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 6, top: 12),
            child: Text(
              title!.toUpperCase(),
              style: GoogleFonts.exo2(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: QuizGalaxyTokens.textMuted,
                letterSpacing: 1.2,
              ),
            ),
          )
        else
          const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
            color: QuizGalaxyTokens.glassFill,
            border: Border.all(color: QuizGalaxyTokens.glassBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
        const SizedBox(height: 6),
      ],
    );
  }
}

class _SettingsDivider extends StatelessWidget {
  const _SettingsDivider();

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 0.5,
      color: Colors.white.withValues(alpha: 0.08),
      indent: 58, // Align with text start: row padding (10) + icon width (36) + gap (12)
      endIndent: 10,
    );
  }
}

