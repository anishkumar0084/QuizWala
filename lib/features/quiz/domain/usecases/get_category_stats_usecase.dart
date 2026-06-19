import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/category_stat_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/repositories/quiz_repository.dart';

class GetCategoryStatsUseCase {
  GetCategoryStatsUseCase(this._repository);

  final QuizRepository _repository;

  Future<Either<Failure, List<CategoryStatEntity>>> call() {
    return _repository.getCategoryStats();
  }
}
