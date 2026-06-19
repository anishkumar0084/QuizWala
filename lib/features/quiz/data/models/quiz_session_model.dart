import 'package:nebula_quiz_ai/features/quiz/domain/entities/quiz_session_entity.dart';

class QuizSessionModel extends QuizSessionEntity {
  const QuizSessionModel({
    required super.categoryId,
    required super.score,
    required super.correctCount,
    required super.totalQuestions,
  });
}
