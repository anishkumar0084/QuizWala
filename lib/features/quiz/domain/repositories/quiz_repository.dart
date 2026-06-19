import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/category_stat_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/friend_challenge_entities.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/daily_challenge_outcome.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/post_submit_user_stats.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/practice_mistakes_bundle.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/quiz_history_item.dart';

abstract class QuizRepository {
  Future<Either<Failure, List<QuestionEntity>>> getQuestions({
    required String categoryId,
    required QuestionDifficulty difficulty,
  });

  Future<Either<Failure, DailyChallengeOutcome>> getDailyChallenge();

  /// Whether today's daily challenge is already completed (no question download).
  Future<Either<Failure, bool>> getDailyChallengeCompletedToday();

  Future<Either<Failure, PostSubmitUserStats>> submitScore({
    required String categoryId,
    required int score,
    required int correctCount,
    required int totalQuestions,
    bool isDailyChallenge,
    String? idempotencyKey,
  });

  Future<Either<Failure, PostSubmitUserStats>> submitQuiz({
    required String categoryId,
    required List<Map<String, String>> answers,
    required int timeTakenSeconds,
    bool isDailyChallenge,
    bool practiceReview,
    bool xpBoosterUsed,
    String? idempotencyKey,
  });

  Future<Either<Failure, int>> getMistakesCount();

  Future<Either<Failure, PracticeMistakesBundle>> getPracticeMistakes({int limit = 10});

  Future<Either<Failure, List<CategoryStatEntity>>> getCategoryStats();

  Future<Either<Failure, List<QuizHistoryItem>>> getQuizHistory({int page = 1, int limit = 8});

  Future<Either<Failure, FriendChallengeCreateResult>> createFriendChallenge({
    required String categoryId,
    QuestionDifficulty? difficulty,
    int? questionCount,
  });

  Future<Either<Failure, FriendChallengeJoinResult>> joinFriendChallenge(String inviteCode);

  Future<Either<Failure, FriendSubmitResult>> submitFriendChallenge({
    required String inviteCode,
    required List<Map<String, String>> answers,
    required int timeTakenSeconds,
  });

  Future<Either<Failure, Map<String, dynamic>>> fetchAiExplanation({
    required String questionId,
    String? method,
  });
}
