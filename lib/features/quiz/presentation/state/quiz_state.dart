import 'package:equatable/equatable.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/friend_challenge_entities.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/quiz_review_item.dart';

sealed class QuizState extends Equatable {
  const QuizState();

  @override
  List<Object?> get props => <Object?>[];
}

final class QuizInitial extends QuizState {
  const QuizInitial();
}

final class QuizLoading extends QuizState {
  const QuizLoading();
}

final class QuizInProgress extends QuizState {
  const QuizInProgress({
    required this.questions,
    required this.currentIndex,
    required this.secondsLeft,
    required this.userAnswers,
    this.categoryId = '',
    this.isDailyChallenge = false,
    this.isPracticeReview = false,
    this.friendInviteCode,
    this.hiddenOptionIndices = const <int>[],
    this.fiftyFiftyUsedQuestionIndices = const <int>{},
    this.freezeUsedQuestionIndices = const <int>{},
    this.xpBoosterActive = false,
  });

  final List<QuestionEntity> questions;
  final int currentIndex;
  final int secondsLeft;
  final List<int?> userAnswers;
  final String categoryId;
  final bool isDailyChallenge;

  /// Server tracks wrong answers; submit uses [practiceReview] without affecting leaderboard score.
  final bool isPracticeReview;

  /// Set for async friend challenge — submit goes to `/quiz/challenges/:code/submit`.
  final String? friendInviteCode;

  /// Wrong options hidden on the current question (50/50 lifeline).
  final List<int> hiddenOptionIndices;

  final Set<int> fiftyFiftyUsedQuestionIndices;
  final Set<int> freezeUsedQuestionIndices;

  /// When true, server applies 2× score on submit (consumes XP booster).
  final bool xpBoosterActive;

  QuestionEntity? get currentQuestion =>
      currentIndex >= 0 && currentIndex < questions.length ? questions[currentIndex] : null;

  @override
  List<Object?> get props => <Object?>[
        questions,
        currentIndex,
        secondsLeft,
        userAnswers,
        categoryId,
        isDailyChallenge,
        isPracticeReview,
        friendInviteCode,
        hiddenOptionIndices,
        fiftyFiftyUsedQuestionIndices,
        freezeUsedQuestionIndices,
        xpBoosterActive,
      ];
}

final class QuizDailyAlreadyDone extends QuizState {
  const QuizDailyAlreadyDone();
}

final class QuizCompleted extends QuizState {
  const QuizCompleted({
    required this.categoryId,
    required this.score,
    required this.correctCount,
    required this.totalQuestions,
    this.review = const <QuizReviewItem>[],
    this.friendResult,
  });

  final String categoryId;
  final int score;
  final int correctCount;
  final int totalQuestions;
  final List<QuizReviewItem> review;

  /// Non-null when this session was a friend challenge.
  final FriendSubmitResult? friendResult;

  @override
  List<Object?> get props =>
      <Object?>[categoryId, score, correctCount, totalQuestions, review, friendResult];
}

final class QuizError extends QuizState {
  const QuizError(
    this.message, {
    this.requiresRegistration = false,
    this.insufficientLives = false,
    this.dailyLimitExceeded = false,
  });

  final String message;
  final bool requiresRegistration;

  /// `GET /quiz/questions` returned `403` + code `INSUFFICIENT_LIVES`.
  final bool insufficientLives;

  /// `GET /quiz/questions` returned `403` + code `DAILY_LIMIT_EXCEEDED`.
  final bool dailyLimitExceeded;

  @override
  List<Object?> get props => <Object?>[message, requiresRegistration, insufficientLives, dailyLimitExceeded];
}
