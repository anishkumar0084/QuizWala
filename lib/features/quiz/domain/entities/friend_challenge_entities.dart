import 'package:equatable/equatable.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';

class FriendChallengeCreateResult extends Equatable {
  const FriendChallengeCreateResult({
    required this.inviteCode,
    required this.challengeId,
    required this.categoryId,
    required this.questions,
  });

  final String inviteCode;
  final String challengeId;
  final String categoryId;
  final List<QuestionEntity> questions;

  @override
  List<Object?> get props => <Object?>[inviteCode, challengeId, categoryId, questions];
}

class FriendChallengeJoinResult extends Equatable {
  const FriendChallengeJoinResult({
    required this.inviteCode,
    required this.categoryId,
    required this.questions,
    required this.youAlreadySubmitted,
  });

  final String inviteCode;
  final String categoryId;
  final List<QuestionEntity> questions;
  final bool youAlreadySubmitted;

  @override
  List<Object?> get props => <Object?>[inviteCode, categoryId, questions, youAlreadySubmitted];
}

class FriendSubmitResult extends Equatable {
  const FriendSubmitResult({
    required this.yourScore,
    required this.yourCorrect,
    required this.totalQuestions,
    required this.waitingForOpponent,
    this.youWon,
    this.tie,
    this.theirScore,
  });

  final int yourScore;
  final int yourCorrect;
  final int totalQuestions;
  final bool waitingForOpponent;
  final bool? youWon;
  final bool? tie;
  final int? theirScore;

  @override
  List<Object?> get props =>
      <Object?>[yourScore, yourCorrect, totalQuestions, waitingForOpponent, youWon, tie, theirScore];
}
