import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/daily_challenge_outcome.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/repositories/quiz_repository.dart';

class GetDailyChallengeUseCase {
  GetDailyChallengeUseCase(this._repository);

  final QuizRepository _repository;

  Future<Either<Failure, DailyChallengeOutcome>> call() {
    return _repository.getDailyChallenge();
  }
}
