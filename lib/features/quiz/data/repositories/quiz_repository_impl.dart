import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/exceptions.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/quiz/data/datasources/quiz_remote_datasource.dart';
import 'package:nebula_quiz_ai/features/quiz/data/models/question_model.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/post_submit_user_stats.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/category_stat_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/friend_challenge_entities.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/daily_challenge_outcome.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/practice_mistakes_bundle.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/quiz_history_item.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/repositories/quiz_repository.dart';

class QuizRepositoryImpl implements QuizRepository {
  QuizRepositoryImpl(this._remote);

  final QuizRemoteDataSource _remote;

  @override
  Future<Either<Failure, List<QuestionEntity>>> getQuestions({
    required String categoryId,
    required QuestionDifficulty difficulty,
  }) async {
    try {
      final list = await _remote.fetchQuestions(categoryId: categoryId, difficulty: difficulty);
      return Right<Failure, List<QuestionEntity>>(list);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, DailyChallengeOutcome>> getDailyChallenge() async {
    try {
      final List<QuestionModel>? list = await _remote.fetchDailyChallenge();
      if (list == null) {
        return const Right<Failure, DailyChallengeOutcome>(DailyChallengeAlreadyDone());
      }
      return Right<Failure, DailyChallengeOutcome>(DailyChallengeQuestions(list));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> getDailyChallengeCompletedToday() async {
    try {
      final bool done = await _remote.fetchDailyChallengeStatus();
      return Right<Failure, bool>(done);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, PostSubmitUserStats>> submitQuiz({
    required String categoryId,
    required List<Map<String, String>> answers,
    required int timeTakenSeconds,
    bool isDailyChallenge = false,
    bool practiceReview = false,
    bool xpBoosterUsed = false,
    String? idempotencyKey,
  }) async {
    try {
      final PostSubmitUserStats stats = await _remote.submitQuizRemote(
        categoryId: categoryId,
        answers: answers,
        timeTakenSeconds: timeTakenSeconds,
        isDailyChallenge: isDailyChallenge,
        practiceReview: practiceReview,
        xpBoosterUsed: xpBoosterUsed,
        idempotencyKey: idempotencyKey,
      );
      return Right<Failure, PostSubmitUserStats>(stats);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> getMistakesCount() async {
    try {
      final int n = await _remote.fetchMistakesCount();
      return Right<Failure, int>(n);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, PracticeMistakesBundle>> getPracticeMistakes({int limit = 10}) async {
    try {
      final PracticeMistakesBundle b = await _remote.fetchPracticeMistakes(limit: limit);
      return Right<Failure, PracticeMistakesBundle>(b);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, PostSubmitUserStats>> submitScore({
    required String categoryId,
    required int score,
    required int correctCount,
    required int totalQuestions,
    bool isDailyChallenge = false,
    String? idempotencyKey,
  }) async {
    try {
      final PostSubmitUserStats stats = await _remote.submitScoreRemote(
        categoryId: categoryId,
        score: score,
        correctCount: correctCount,
        totalQuestions: totalQuestions,
        isDailyChallenge: isDailyChallenge,
        idempotencyKey: idempotencyKey,
      );
      return Right<Failure, PostSubmitUserStats>(stats);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CategoryStatEntity>>> getCategoryStats() async {
    try {
      final list = await _remote.fetchCategoryStats();
      return Right<Failure, List<CategoryStatEntity>>(list);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<QuizHistoryItem>>> getQuizHistory({int page = 1, int limit = 8}) async {
    try {
      final List<QuizHistoryItem> list = await _remote.fetchQuizHistory(page: page, limit: limit);
      return Right<Failure, List<QuizHistoryItem>>(list);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, FriendChallengeCreateResult>> createFriendChallenge({
    required String categoryId,
    QuestionDifficulty? difficulty,
    int? questionCount,
  }) async {
    try {
      final r = await _remote.createFriendChallengeRemote(
        categoryId: categoryId,
        difficulty: difficulty,
        questionCount: questionCount,
      );
      return Right<Failure, FriendChallengeCreateResult>(r);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, FriendChallengeJoinResult>> joinFriendChallenge(String inviteCode) async {
    try {
      final r = await _remote.joinFriendChallengeRemote(inviteCode);
      return Right<Failure, FriendChallengeJoinResult>(r);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, FriendSubmitResult>> submitFriendChallenge({
    required String inviteCode,
    required List<Map<String, String>> answers,
    required int timeTakenSeconds,
  }) async {
    try {
      final r = await _remote.submitFriendChallengeRemote(
        inviteCode: inviteCode,
        answers: answers,
        timeTakenSeconds: timeTakenSeconds,
      );
      return Right<Failure, FriendSubmitResult>(r);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> fetchAiExplanation({
    required String questionId,
    String? method,
  }) async {
    try {
      final r = await _remote.fetchAiExplanation(
        questionId: questionId,
        method: method,
      );
      return Right<Failure, Map<String, dynamic>>(r);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
