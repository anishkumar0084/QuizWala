import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_primary_button.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_shell_background.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/auth_notifier.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/battle/presentation/battle_live_notifier.dart';
import 'package:nebula_quiz_ai/features/battle/presentation/battle_live_state.dart';
import 'package:nebula_quiz_ai/features/home/presentation/home_notifier.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/widgets/option_tile_widget.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/widgets/question_card_widget.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// Live 1v1 battle driven by Socket.IO (`battle:*` events).
class LiveBattlePlayScreen extends ConsumerWidget {
  const LiveBattlePlayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final BattleLiveState b = ref.watch(battleLiveNotifierProvider);
    final AuthState auth = ref.watch(authNotifierProvider);
    final String myName = auth is AuthAuthenticated ? auth.user.name : l10n.liveBattleYou;

    if (b.phase == BattleLivePhase.idle && b.roomId == null && b.errorMessage == null) {
      return _BattleShell(
        onBack: () => context.pop(),
        title: l10n.liveBattleTitle,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              l10n.battleLiveEmptyHint,
              textAlign: TextAlign.center,
              style: GoogleFonts.rajdhani(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: QuizGalaxyTokens.textMuted,
                height: 1.4,
              ),
            ),
          ),
        ),
      );
    }

    final shell = _BattleShell(
      onBack: () {
        if (b.phase == BattleLivePhase.finding ||
            b.phase == BattleLivePhase.connecting ||
            b.phase == BattleLivePhase.playing ||
            b.phase == BattleLivePhase.countdown) {
          ref.read(battleLiveNotifierProvider.notifier).cancelMatchmaking();
        }
        context.pop();
      },
      title: l10n.liveBattleTitle,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: <Widget>[
          if (b.errorMessage != null)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                color: QuizGalaxyTokens.red.withValues(alpha: 0.12),
                border: Border.all(color: QuizGalaxyTokens.red.withValues(alpha: 0.45)),
              ),
              child: Text(
                b.errorMessage!,
                style: GoogleFonts.rajdhani(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: QuizGalaxyTokens.red,
                  height: 1.35,
                ),
              ),
            ),
          _ScoresRow(
            myName: myName,
            opponentName: b.opponentName ?? l10n.liveBattleOpponent,
            yours: b.yourScore,
            opp: b.opponentScore,
          ),
          const SizedBox(height: 16),
          if (b.phase == BattleLivePhase.countdown && b.roomId != null)
            Text(
              '${l10n.battleFindingTitle}\n${b.categoryName ?? ''}',
              textAlign: TextAlign.center,
              style: GoogleFonts.exo2(color: QuizGalaxyTokens.textMuted, fontWeight: FontWeight.w700),
            ),
          if ((b.phase == BattleLivePhase.playing || b.phase == BattleLivePhase.countdown) &&
              b.roundTotal > 0 &&
              b.roundIndex > 0)
            Text(
              l10n.liveBattleRoundLine(b.roundIndex, b.roundTotal, b.categoryName ?? ''),
              textAlign: TextAlign.center,
              style: GoogleFonts.exo2(color: QuizGalaxyTokens.textMuted, fontWeight: FontWeight.w700),
            ),
          const SizedBox(height: 12),
          if (b.phase == BattleLivePhase.playing && b.currentQuestion != null)
            _QuestionCard(
              question: b.currentQuestion!,
              secondsLeft: b.secondsLeft,
              lastCorrectIndex: b.lastCorrectIndex,
              lastExplanation: b.lastExplanation,
              onPick: (int i) => ref.read(battleLiveNotifierProvider.notifier).submitAnswer(i),
            ),
          if (b.phase == BattleLivePhase.finished) ...<Widget>[
            const SizedBox(height: 20),
            Text(
              b.youWon == true
                  ? l10n.battleResultYouWon
                  : b.youWon == false
                      ? l10n.battleResultYouLost
                      : l10n.battleResultDraw,
              textAlign: TextAlign.center,
              style: GoogleFonts.exo2(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: QuizGalaxyTokens.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${l10n.battleXpEarnedLine(b.xpEarned)}${b.byDisconnect ? l10n.battleOpponentLeftSuffix : ''}',
              textAlign: TextAlign.center,
              style: GoogleFonts.rajdhani(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: QuizGalaxyTokens.textMuted,
              ),
            ),
            const SizedBox(height: 20),
            GalaxyPrimaryButton(
              label: l10n.gotIt,
              onPressed: () {
                ref.read(battleLiveNotifierProvider.notifier).resetSession();
                ref.invalidate(profileNotifierProvider);
                ref.invalidate(homeNotifierProvider);
                context.pop();
              },
            ),
          ],
        ],
      ),
    );

    return Stack(
      children: <Widget>[
        shell,
        if (b.isReconnecting)
          Positioned.fill(
            child: ColoredBox(
              color: Colors.black.withValues(alpha: 0.6),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const CircularProgressIndicator(color: QuizGalaxyTokens.cyan),
                    const SizedBox(height: 16),
                    Text(
                      'Reconnecting to battle...',
                      style: GoogleFonts.rajdhani(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (b.opponentDisconnected)
          Positioned.fill(
            child: ColoredBox(
              color: Colors.black.withValues(alpha: 0.65),
              child: Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: QuizGalaxyTokens.glassFill,
                    borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
                    border: Border.all(color: QuizGalaxyTokens.glassBorder, width: 1.5),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const Text('🚨', style: TextStyle(fontSize: 48, decoration: TextDecoration.none)),
                      const SizedBox(height: 16),
                      Text(
                        'Opponent Disconnected',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.exo2(
                          color: QuizGalaxyTokens.red,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          decoration: TextDecoration.none,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Waiting for opponent to reconnect...',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.rajdhani(
                          color: QuizGalaxyTokens.textMuted,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.none,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          color: QuizGalaxyTokens.red.withValues(alpha: 0.15),
                          border: Border.all(color: QuizGalaxyTokens.red.withValues(alpha: 0.5)),
                        ),
                        child: Text(
                          '${b.opponentDisconnectSecondsLeft}s',
                          style: GoogleFonts.exo2(
                            color: QuizGalaxyTokens.red,
                            fontWeight: FontWeight.w900,
                            fontSize: 24,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _BattleShell extends StatelessWidget {
  const _BattleShell({
    required this.onBack,
    required this.title,
    required this.body,
  });

  final VoidCallback onBack;
  final String title;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return GalaxyShellBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: QuizGalaxyTokens.textPrimary),
            onPressed: onBack,
          ),
          title: Text(
            title,
            style: GoogleFonts.exo2(
              fontWeight: FontWeight.w800,
              fontSize: 18,
              color: QuizGalaxyTokens.textPrimary,
            ),
          ),
        ),
        body: body,
      ),
    );
  }
}

class _ScoresRow extends StatelessWidget {
  const _ScoresRow({
    required this.myName,
    required this.opponentName,
    required this.yours,
    required this.opp,
  });

  final String myName;
  final String opponentName;
  final int yours;
  final int opp;

  @override
  Widget build(BuildContext context) {
    final int total = yours + opp;
    final double ratio = total <= 0 ? 0.5 : yours / total;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
        color: QuizGalaxyTokens.glassFill,
        border: Border.all(color: QuizGalaxyTokens.glassBorder, width: 1.5),
      ),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              _Av(
                label: myName.isNotEmpty ? myName : 'You',
                letter: myName.isNotEmpty ? myName[0] : '?',
                color: QuizGalaxyTokens.purple,
              ),
              const Text('⚔️', style: TextStyle(fontSize: 28)),
              _Av(
                label: opponentName,
                letter: opponentName.isNotEmpty ? opponentName[0] : '?',
                color: QuizGalaxyTokens.gold,
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              height: 8,
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  ColoredBox(color: Colors.white.withValues(alpha: 0.08)),
                  FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: ratio.clamp(0.05, 0.95),
                    child: const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: <Color>[QuizGalaxyTokens.purple, QuizGalaxyTokens.cyan],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '$yours XP',
                style: GoogleFonts.exo2(color: QuizGalaxyTokens.cyan, fontWeight: FontWeight.w800),
              ),
              Text(
                '$opp XP',
                style: GoogleFonts.exo2(color: QuizGalaxyTokens.gold, fontWeight: FontWeight.w800),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Av extends StatelessWidget {
  const _Av({required this.label, required this.letter, required this.color});

  final String label;
  final String letter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        CircleAvatar(
          radius: 28,
          backgroundColor: color.withValues(alpha: 0.35),
          child: Text(
            letter.toUpperCase(),
            style: GoogleFonts.exo2(
              fontWeight: FontWeight.w900,
              color: QuizGalaxyTokens.textPrimary,
              fontSize: 20,
            ),
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          width: 100,
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.exo2(
              fontWeight: FontWeight.w700,
              fontSize: 12,
              color: QuizGalaxyTokens.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

class _QuestionCard extends StatefulWidget {
  const _QuestionCard({
    required this.question,
    required this.secondsLeft,
    required this.lastCorrectIndex,
    required this.lastExplanation,
    required this.onPick,
  });

  final QuestionEntity question;
  final int secondsLeft;
  final int? lastCorrectIndex;
  final String? lastExplanation;
  final ValueChanged<int> onPick;

  @override
  State<_QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends State<_QuestionCard> {
  int? _selectedIndex;

  @override
  void didUpdateWidget(covariant _QuestionCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.question.id != oldWidget.question.id) {
      _selectedIndex = null;
    }
  }

  Color _timerColor() {
    if (widget.secondsLeft <= 3) {
      return QuizGalaxyTokens.red;
    }
    if (widget.secondsLeft < 6) {
      return QuizGalaxyTokens.gold;
    }
    return QuizGalaxyTokens.cyan;
  }

  @override
  Widget build(BuildContext context) {
    final bool revealed = widget.lastCorrectIndex != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: _timerColor().withValues(alpha: 0.15),
              border: Border.all(color: _timerColor().withValues(alpha: 0.5)),
            ),
            child: Text(
              '${widget.secondsLeft}s',
              style: GoogleFonts.exo2(
                color: _timerColor(),
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        QuestionCardWidget(questionText: widget.question.question),
        const SizedBox(height: 14),
        IgnorePointer(
          ignoring: _selectedIndex != null || revealed,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: List<Widget>.generate(widget.question.options.length, (int i) {
              return OptionTileWidget(
                label: widget.question.options[i],
                indexLabel: String.fromCharCode(65 + i),
                showResult: revealed,
                isSelected: _selectedIndex == i,
                isCorrect: revealed && i == widget.lastCorrectIndex,
                onTap: () {
                  setState(() {
                    _selectedIndex = i;
                  });
                  widget.onPick(i);
                },
              );
            }),
          ),
        ),
        if (widget.lastExplanation != null && widget.lastExplanation!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
                color: QuizGalaxyTokens.cyan.withValues(alpha: 0.08),
                border: Border.all(color: QuizGalaxyTokens.cyan.withValues(alpha: 0.35), width: 1.2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const Icon(Icons.lightbulb_outline_rounded, color: QuizGalaxyTokens.cyan, size: 18),
                      const SizedBox(width: 6),
                      Text(
                        'ROUND EXPLANATION',
                        style: GoogleFonts.rajdhani(
                          color: QuizGalaxyTokens.cyan,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.lastExplanation!,
                    style: GoogleFonts.rajdhani(
                      color: QuizGalaxyTokens.textMuted,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
