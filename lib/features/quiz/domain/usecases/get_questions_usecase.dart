import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/repositories/quiz_repository.dart';

class GetQuestionsUseCase {
  GetQuestionsUseCase(this._repository);

  final QuizRepository _repository;

  Future<Either<Failure, List<QuestionEntity>>> call({
    required String categoryId,
    required QuestionDifficulty difficulty,
  }) {
    return _repository.getQuestions(categoryId: categoryId, difficulty: difficulty);
  }
}
