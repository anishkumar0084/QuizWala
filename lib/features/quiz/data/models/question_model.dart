import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';

class QuestionModel extends QuestionEntity {
  const QuestionModel({
    required super.id,
    required super.question,
    required super.options,
    required super.correctIndex,
    required super.difficulty,
    super.explanation,
    required super.categoryId,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    final diff = (json['difficulty'] as String? ?? 'easy').toLowerCase();
    QuestionDifficulty d = QuestionDifficulty.easy;
    if (diff == 'medium') d = QuestionDifficulty.medium;
    if (diff == 'hard') d = QuestionDifficulty.hard;
    return QuestionModel(
      id: json['id'] as String? ?? '',
      question: json['question'] as String? ?? '',
      options: (json['options'] as List<dynamic>? ?? <dynamic>[]).map((dynamic e) => e.toString()).toList(),
      correctIndex: (json['correctIndex'] as num?)?.toInt() ?? 0,
      difficulty: d,
      explanation: json['explanation'] as String?,
      categoryId: json['categoryId'] as String? ?? '',
    );
  }
}
