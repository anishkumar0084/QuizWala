import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';

/// Live PvP phases driven by `/battle` Socket.IO namespace.
enum BattleLivePhase {
  idle,
  connecting,
  finding,
  countdown,
  playing,
  finished,
}

class BattleLiveState {
  const BattleLiveState({
    this.phase = BattleLivePhase.idle,
    this.roomId,
    this.myUserId,
    this.opponentName,
    this.opponentUserId,
    this.categoryName,
    this.mode,
    this.questionCount = 0,
    this.secondsPerQuestion = 30,
    this.suddenDeath = false,
    this.roundIndex = 0,
    this.roundTotal = 0,
    this.secondsLeft = 0,
    this.currentQuestion,
    this.lastCorrectIndex,
    this.lastExplanation,
    this.yourScore = 0,
    this.opponentScore = 0,
    this.youWon,
    this.xpEarned = 0,
    this.byDisconnect = false,
    this.errorMessage,
    this.opponentDisconnected = false,
    this.opponentDisconnectSecondsLeft = 0,
    this.isReconnecting = false,
    this.inviteOpponentName,
  });

  final BattleLivePhase phase;
  final String? roomId;
  final String? myUserId;
  final String? opponentName;
  final String? opponentUserId;
  final String? categoryName;
  final String? mode;
  final String? inviteOpponentName;

  final int questionCount;
  final int secondsPerQuestion;
  final bool suddenDeath;

  final int roundIndex;
  final int roundTotal;
  final int secondsLeft;

  final QuestionEntity? currentQuestion;
  final int? lastCorrectIndex;
  final String? lastExplanation;

  final int yourScore;
  final int opponentScore;

  final bool? youWon;
  final int xpEarned;
  final bool byDisconnect;

  final String? errorMessage;

  final bool opponentDisconnected;
  final int opponentDisconnectSecondsLeft;
  final bool isReconnecting;

  BattleLiveState copyWith({
    BattleLivePhase? phase,
    String? roomId,
    String? myUserId,
    String? opponentName,
    String? opponentUserId,
    String? categoryName,
    String? mode,
    int? questionCount,
    int? secondsPerQuestion,
    bool? suddenDeath,
    int? roundIndex,
    int? roundTotal,
    int? secondsLeft,
    QuestionEntity? currentQuestion,
    bool clearQuestion = false,
    int? lastCorrectIndex,
    String? lastExplanation,
    bool clearLastResult = false,
    int? yourScore,
    int? opponentScore,
    bool? youWon,
    int? xpEarned,
    bool? byDisconnect,
    String? errorMessage,
    bool clearError = false,
    bool? opponentDisconnected,
    int? opponentDisconnectSecondsLeft,
    bool? isReconnecting,
    String? inviteOpponentName,
  }) {
    return BattleLiveState(
      phase: phase ?? this.phase,
      roomId: roomId ?? this.roomId,
      myUserId: myUserId ?? this.myUserId,
      opponentName: opponentName ?? this.opponentName,
      opponentUserId: opponentUserId ?? this.opponentUserId,
      categoryName: categoryName ?? this.categoryName,
      mode: mode ?? this.mode,
      questionCount: questionCount ?? this.questionCount,
      secondsPerQuestion: secondsPerQuestion ?? this.secondsPerQuestion,
      suddenDeath: suddenDeath ?? this.suddenDeath,
      roundIndex: roundIndex ?? this.roundIndex,
      roundTotal: roundTotal ?? this.roundTotal,
      secondsLeft: secondsLeft ?? this.secondsLeft,
      currentQuestion: clearQuestion ? null : (currentQuestion ?? this.currentQuestion),
      lastCorrectIndex: clearLastResult ? null : (lastCorrectIndex ?? this.lastCorrectIndex),
      lastExplanation: clearLastResult ? null : (lastExplanation ?? this.lastExplanation),
      yourScore: yourScore ?? this.yourScore,
      opponentScore: opponentScore ?? this.opponentScore,
      youWon: youWon ?? this.youWon,
      xpEarned: xpEarned ?? this.xpEarned,
      byDisconnect: byDisconnect ?? this.byDisconnect,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      opponentDisconnected: opponentDisconnected ?? this.opponentDisconnected,
      opponentDisconnectSecondsLeft: opponentDisconnectSecondsLeft ?? this.opponentDisconnectSecondsLeft,
      isReconnecting: isReconnecting ?? this.isReconnecting,
      inviteOpponentName: inviteOpponentName ?? this.inviteOpponentName,
    );
  }
}
