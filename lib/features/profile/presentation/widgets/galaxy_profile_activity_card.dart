import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/quiz_history_item.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// Recent quiz sessions from `GET /quiz/history`.
class GalaxyProfileActivityCard extends StatelessWidget {
  const GalaxyProfileActivityCard({super.key, required this.sessions});

  final List<QuizHistoryItem> sessions;

  static const List<String> _emojiRot = <String>['🎯', '🧬', '📚', '🏆'];

  String _emojiFor(int index, QuizHistoryItem q) {
    if (q.isDailyChallenge) {
      return '⚡';
    }
    return _emojiRot[index % _emojiRot.length];
  }

  (Color bg, Color border) _iconColors(int index, QuizHistoryItem q) {
    if (q.isDailyChallenge) {
      return (const Color(0x3306B6D4), const Color(0x4D06B6D4));
    }
    final List<(Color, Color)> palette = <(Color, Color)>[
      (const Color(0x3310B981), const Color(0x4D10B981)),
      (const Color(0x3306B6D4), const Color(0x4D06B6D4)),
      (const Color(0x33F59E0B), const Color(0x4DF59E0B)),
      (const Color(0x337C3AED), const Color(0x4D7C3AED)),
    ];
    return palette[index % palette.length];
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final String localeTag = Localizations.localeOf(context).toLanguageTag();
    final DateFormat whenFmt = DateFormat.yMMMd(localeTag).add_Hm();

    return Container(
      margin: const EdgeInsets.fromLTRB(
        AppDimensions.gutterGalaxy,
        0,
        AppDimensions.gutterGalaxy,
        14,
      ),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
        color: QuizGalaxyTokens.glassFill,
        border: Border.all(color: QuizGalaxyTokens.glassBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            l10n.profileActivityCardHead,
            style: GoogleFonts.exo2(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: QuizGalaxyTokens.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          if (sessions.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                l10n.profileActivityEmpty,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: QuizGalaxyTokens.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          else
            ...List<Widget>.generate(sessions.length, (int i) {
              final QuizHistoryItem q = sessions[i];
              final String title = (q.categoryName != null && q.categoryName!.trim().isNotEmpty)
                  ? q.categoryName!.trim()
                  : l10n.profileActivityQuizFallback;
              final String whenStr = q.completedAt != null
                  ? whenFmt.format(q.completedAt!.toLocal())
                  : '—';
              final String sub = l10n.profileActivityQuizSubtitle(
                q.correctCount,
                q.totalQuestions,
                whenStr,
              );
              final (Color bg, Color border) = _iconColors(i, q);
              return Padding(
                padding: EdgeInsets.only(bottom: i == sessions.length - 1 ? 0 : 8),
                child: _ActRow(
                  emoji: _emojiFor(i, q),
                  iconBg: bg,
                  iconBorder: border,
                  title: q.isDailyChallenge ? '${l10n.profileActivityDailyBadge} · $title' : title,
                  subtitle: sub,
                  pts: '+${q.score} XP',
                ),
              );
            }),
        ],
      ),
    );
  }
}

class _ActRow extends StatelessWidget {
  const _ActRow({
    required this.emoji,
    required this.iconBg,
    required this.iconBorder,
    required this.title,
    required this.subtitle,
    required this.pts,
  });

  final String emoji;
  final Color iconBg;
  final Color iconBorder;
  final String title;
  final String subtitle;
  final String pts;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white.withValues(alpha: 0.03),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: iconBg,
              border: Border.all(color: iconBorder),
            ),
            child: Text(emoji, style: const TextStyle(fontSize: 16)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.exo2(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: QuizGalaxyTokens.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    height: 1.25,
                    color: QuizGalaxyTokens.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            pts,
            style: GoogleFonts.exo2(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: QuizGalaxyTokens.gold,
            ),
          ),
        ],
      ),
    );
  }
}
