import 'package:nebula_quiz_ai/features/quiz/domain/entities/category_stat_entity.dart';

class CategoryStatModel extends CategoryStatEntity {
  const CategoryStatModel({
    required super.categoryId,
    super.categoryName,
    required super.sessionsPlayed,
    required super.questionsAnswered,
    required super.correctAnswers,
    required super.accuracy,
    super.suggestedDifficulty = 'medium',
  });

  factory CategoryStatModel.fromJson(Map<String, dynamic> json) {
    final String raw = (json['suggestedDifficulty'] as String?)?.toLowerCase().trim() ?? 'medium';
    final String diff =
        raw == 'easy' || raw == 'hard' || raw == 'medium' ? raw : 'medium';
    return CategoryStatModel(
      categoryId: json['categoryId'] as String,
      categoryName: json['categoryName'] as String?,
      sessionsPlayed: (json['sessionsPlayed'] as num).toInt(),
      questionsAnswered: (json['questionsAnswered'] as num).toInt(),
      correctAnswers: (json['correctAnswers'] as num).toInt(),
      accuracy: (json['accuracy'] as num).toDouble(),
      suggestedDifficulty: diff,
    );
  }
}
