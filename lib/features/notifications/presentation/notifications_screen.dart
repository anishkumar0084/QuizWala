import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/notifications/notification_deep_link.dart';
import 'package:nebula_quiz_ai/core/notifications/notification_inbox_notifier.dart';
import 'package:nebula_quiz_ai/core/notifications/stored_push_notification.dart';
import 'package:nebula_quiz_ai/core/widgets/common/qw_empty_widget.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_shell_background.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(notificationInboxNotifierProvider.notifier).markAllRead();
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final List<StoredPushNotification> items = ref.watch(notificationInboxNotifierProvider);
    final String localeTag = Localizations.localeOf(context).toLanguageTag();
    final DateFormat fmt = DateFormat.yMMMd(localeTag).add_Hm();

    return GalaxyShellBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            l10n.notificationsTitle,
            style: GoogleFonts.exo2(fontWeight: FontWeight.w800, fontSize: 18),
          ),
        ),
        body: items.isEmpty
            ? QwEmptyWidget(message: l10n.notificationsEmpty, iconKind: GalaxyIconKind.notification)
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  AppDimensions.paddingMd,
                  AppDimensions.paddingSm,
                  AppDimensions.paddingMd,
                  24,
                ),
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: AppDimensions.paddingXs),
                itemBuilder: (BuildContext context, int index) {
                  final StoredPushNotification n = items[index];
                  final bool canOpen = n.route != null && isNebulaQuizNotificationRoute(n.route!);
                  return Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
                      onTap: canOpen ? () => context.go(n.route!) : null,
                      child: Ink(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
                          color: QuizGalaxyTokens.glassFill,
                          border: Border.all(
                            color: n.read
                                ? QuizGalaxyTokens.glassBorder
                                : QuizGalaxyTokens.purple.withValues(alpha: 0.4),
                            width: n.read ? 1 : 1.5,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(AppDimensions.paddingMd),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Icon(
                                    Icons.notifications_active_outlined,
                                    size: 22,
                                    color: n.read ? QuizGalaxyTokens.textMuted : QuizGalaxyTokens.cyan,
                                  ),
                                  const SizedBox(width: AppDimensions.paddingSm),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          n.title,
                                          style: GoogleFonts.exo2(
                                            fontSize: 14,
                                            fontWeight: n.read ? FontWeight.w600 : FontWeight.w800,
                                            color: QuizGalaxyTokens.textPrimary,
                                          ),
                                        ),
                                        if (n.body.isNotEmpty) ...<Widget>[
                                          const SizedBox(height: AppDimensions.paddingXs),
                                          Text(
                                            n.body,
                                            style: GoogleFonts.rajdhani(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: QuizGalaxyTokens.textMuted,
                                              height: 1.35,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppDimensions.paddingSm),
                              Row(
                                children: <Widget>[
                                  Text(
                                    fmt.format(DateTime.fromMillisecondsSinceEpoch(n.receivedAtMs)),
                                    style: GoogleFonts.rajdhani(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: QuizGalaxyTokens.textMuted,
                                    ),
                                  ),
                                  if (canOpen) ...<Widget>[
                                    const Spacer(),
                                    Text(
                                      l10n.notificationsOpenLink,
                                      style: GoogleFonts.exo2(
                                        fontSize: 12,
                                        color: QuizGalaxyTokens.cyan,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const Icon(
                                      Icons.chevron_right_rounded,
                                      size: 20,
                                      color: QuizGalaxyTokens.cyan,
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
