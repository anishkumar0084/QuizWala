import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_primary_button.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

Future<bool> showOutOfLivesSheet(
  BuildContext context, {
  required int currentGems,
  required Future<bool> Function() onWatchAd,
  required Future<String?> Function() onUnlockWithGems,
}) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  final res = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (BuildContext ctx) {
      return _OutOfLivesBody(
        l10n: l10n,
        currentGems: currentGems,
        onWatchAd: onWatchAd,
        onUnlockWithGems: onUnlockWithGems,
      );
    },
  );
  return res ?? false;
}

class _OutOfLivesBody extends StatefulWidget {
  const _OutOfLivesBody({
    required this.l10n,
    required this.currentGems,
    required this.onWatchAd,
    required this.onUnlockWithGems,
  });

  final AppLocalizations l10n;
  final int currentGems;
  final Future<bool> Function() onWatchAd;
  final Future<String?> Function() onUnlockWithGems;

  @override
  State<_OutOfLivesBody> createState() => _OutOfLivesBodyState();
}

class _OutOfLivesBodyState extends State<_OutOfLivesBody> {
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    final bool hasGems = widget.currentGems >= 20;

    return Padding(
      padding: EdgeInsets.fromLTRB(12, 0, 12, MediaQuery.paddingOf(context).bottom + 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(22), bottom: Radius.circular(22)),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              const Color(0xFF12064A).withValues(alpha: 0.98),
              const Color(0xFF07021A).withValues(alpha: 0.99),
            ],
          ),
          border: Border.all(color: QuizGalaxyTokens.purple.withValues(alpha: 0.35)),
          boxShadow: <BoxShadow>[
            BoxShadow(color: Colors.black.withValues(alpha: 0.45), blurRadius: 24, offset: const Offset(0, -4)),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                widget.l10n.limitOutOfLivesTitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.exo2(fontSize: 18, fontWeight: FontWeight.w900, color: QuizGalaxyTokens.textPrimary),
              ),
              const SizedBox(height: 8),
              Text(
                widget.l10n.limitOutOfLivesMessage,
                textAlign: TextAlign.center,
                style: GoogleFonts.rajdhani(fontSize: 14, fontWeight: FontWeight.w600, color: QuizGalaxyTokens.textMuted),
              ),
              const SizedBox(height: 20),
              if (_loading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: CircularProgressIndicator(color: QuizGalaxyTokens.cyan),
                  ),
                )
              else ...[
                GalaxyPrimaryButton(
                  label: widget.l10n.limitOutOfLivesUpgrade,
                  onPressed: () {
                    HapticFeedback.mediumImpact();
                    Navigator.of(context).pop(false);
                    context.push('/home/subscription');
                  },
                ),
                const SizedBox(height: 10),
                _OptionButton(
                  label: widget.l10n.limitOutOfLivesWatchAd,
                  color: QuizGalaxyTokens.cyan,
                  onPressed: () async {
                    HapticFeedback.lightImpact();
                    setState(() => _loading = true);
                    final success = await widget.onWatchAd();
                    if (!context.mounted) return;
                    setState(() => _loading = false);
                    if (success) {
                      Navigator.of(context).pop(true);
                    }
                  },
                ),
                const SizedBox(height: 10),
                _OptionButton(
                  label: widget.l10n.limitOutOfLivesGems,
                  color: hasGems ? QuizGalaxyTokens.purple : Colors.white.withValues(alpha: 0.12),
                  onPressed: hasGems
                      ? () async {
                          HapticFeedback.lightImpact();
                          setState(() => _loading = true);
                          final err = await widget.onUnlockWithGems();
                          if (!context.mounted) return;
                          setState(() => _loading = false);
                          if (err == null) {
                            showGalaxySnackBar(context, widget.l10n.limitGemsRefilled);
                            Navigator.of(context).pop(true);
                          } else {
                            showGalaxySnackBar(context, err);
                          }
                        }
                      : null,
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(
                    'Cancel',
                    style: GoogleFonts.exo2(color: QuizGalaxyTokens.textMuted, fontSize: 13, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

Future<bool> showDailyQuestionLimitSheet(
  BuildContext context, {
  required int currentGems,
  required Future<String?> Function() onUnlockWithGems,
}) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  final res = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (BuildContext ctx) {
      return _DailyLimitBody(
        title: l10n.limitQuestionsTitle,
        message: l10n.limitQuestionsMessage,
        upgradeLabel: l10n.limitQuestionsUpgrade,
        gemsLabel: l10n.limitQuestionsGems,
        needGemsLabel: l10n.limitQuestionsNeedGems,
        requiredGems: 10,
        currentGems: currentGems,
        onUnlockWithGems: onUnlockWithGems,
      );
    },
  );
  return res ?? false;
}

Future<bool> showDailyBattleLimitSheet(
  BuildContext context, {
  required int currentGems,
  required Future<String?> Function() onUnlockWithGems,
}) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  final res = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (BuildContext ctx) {
      return _DailyLimitBody(
        title: l10n.limitBattlesTitle,
        message: l10n.limitBattlesMessage,
        upgradeLabel: l10n.limitBattlesUpgrade,
        gemsLabel: l10n.limitBattlesGems,
        needGemsLabel: l10n.limitBattlesNeedGems,
        requiredGems: 15,
        currentGems: currentGems,
        onUnlockWithGems: onUnlockWithGems,
      );
    },
  );
  return res ?? false;
}

class _DailyLimitBody extends StatefulWidget {
  const _DailyLimitBody({
    required this.title,
    required this.message,
    required this.upgradeLabel,
    required this.gemsLabel,
    required this.needGemsLabel,
    required this.requiredGems,
    required this.currentGems,
    required this.onUnlockWithGems,
  });

  final String title;
  final String message;
  final String upgradeLabel;
  final String gemsLabel;
  final String needGemsLabel;
  final int requiredGems;
  final int currentGems;
  final Future<String?> Function() onUnlockWithGems;

  @override
  State<_DailyLimitBody> createState() => _DailyLimitBodyState();
}

class _DailyLimitBodyState extends State<_DailyLimitBody> {
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    final bool hasGems = widget.currentGems >= widget.requiredGems;
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(12, 0, 12, MediaQuery.paddingOf(context).bottom + 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(22), bottom: Radius.circular(22)),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              const Color(0xFF12064A).withValues(alpha: 0.98),
              const Color(0xFF07021A).withValues(alpha: 0.99),
            ],
          ),
          border: Border.all(color: QuizGalaxyTokens.purple.withValues(alpha: 0.35)),
          boxShadow: <BoxShadow>[
            BoxShadow(color: Colors.black.withValues(alpha: 0.45), blurRadius: 24, offset: const Offset(0, -4)),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: GoogleFonts.exo2(fontSize: 18, fontWeight: FontWeight.w900, color: QuizGalaxyTokens.textPrimary),
              ),
              const SizedBox(height: 8),
              Text(
                widget.message,
                textAlign: TextAlign.center,
                style: GoogleFonts.rajdhani(fontSize: 14, fontWeight: FontWeight.w600, color: QuizGalaxyTokens.textMuted),
              ),
              const SizedBox(height: 20),
              if (_loading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: CircularProgressIndicator(color: QuizGalaxyTokens.cyan),
                  ),
                )
              else ...[
                GalaxyPrimaryButton(
                  label: widget.upgradeLabel,
                  onPressed: () {
                    HapticFeedback.mediumImpact();
                    Navigator.of(context).pop(false);
                    context.push('/home/subscription');
                  },
                ),
                const SizedBox(height: 10),
                _OptionButton(
                  label: hasGems ? widget.gemsLabel : widget.needGemsLabel,
                  color: hasGems ? QuizGalaxyTokens.purple : Colors.white.withValues(alpha: 0.12),
                  onPressed: hasGems
                      ? () async {
                          HapticFeedback.lightImpact();
                          setState(() => _loading = true);
                          final err = await widget.onUnlockWithGems();
                          if (!context.mounted) return;
                          setState(() => _loading = false);
                          if (err == null) {
                            showGalaxySnackBar(context, l10n.limitGemsRefilled);
                            Navigator.of(context).pop(true);
                          } else {
                            showGalaxySnackBar(context, err);
                          }
                        }
                      : null,
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(
                    'Cancel',
                    style: GoogleFonts.exo2(color: QuizGalaxyTokens.textMuted, fontSize: 13, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionButton extends StatelessWidget {
  const _OptionButton({required this.label, required this.color, required this.onPressed});

  final String label;
  final Color color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final bool disabled = onPressed == null;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppDimensions.radiusGalaxyButton),
        child: Ink(
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimensions.radiusGalaxyButton),
            border: Border.all(
              color: disabled
                  ? Colors.white.withValues(alpha: 0.08)
                  : color.withValues(alpha: 0.5),
              width: 1.5,
            ),
            color: disabled
                ? Colors.white.withValues(alpha: 0.04)
                : color.withValues(alpha: 0.1),
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.exo2(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: disabled ? QuizGalaxyTokens.textMuted : QuizGalaxyTokens.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
