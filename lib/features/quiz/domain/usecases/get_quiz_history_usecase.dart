import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/quiz_history_item.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/repositories/quiz_repository.dart';

class GetQuizHistoryUseCase {
  GetQuizHistoryUseCase(this._repository);

  final QuizRepository _repository;

  Future<Either<Failure, List<QuizHistoryItem>>> call({int page = 1, int limit = 8}) {
    return _repository.getQuizHistory(page: page, limit: limit);
  }
}
