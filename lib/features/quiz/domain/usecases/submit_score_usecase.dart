import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/post_submit_user_stats.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/repositories/quiz_repository.dart';

class SubmitScoreUseCase {
  SubmitScoreUseCase(this._repository);

  final QuizRepository _repository;

  Future<Either<Failure, PostSubmitUserStats>> call({
    required String categoryId,
    required int score,
    required int correctCount,
    required int totalQuestions,
    bool isDailyChallenge = false,
    String? idempotencyKey,
  }) {
    return _repository.submitScore(
      categoryId: categoryId,
      score: score,
      correctCount: correctCount,
      totalQuestions: totalQuestions,
      isDailyChallenge: isDailyChallenge,
      idempotencyKey: idempotencyKey,
    );
  }
}
