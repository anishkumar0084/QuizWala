import 'package:equatable/equatable.dart';

class CategoryStatEntity extends Equatable {
  const CategoryStatEntity({
    required this.categoryId,
    this.categoryName,
    required this.sessionsPlayed,
    required this.questionsAnswered,
    required this.correctAnswers,
    required this.accuracy,
    this.suggestedDifficulty = 'medium',
  });

  final String categoryId;
  final String? categoryName;
  final int sessionsPlayed;
  final int questionsAnswered;
  final int correctAnswers;

  /// 0–100 from server.
  final double accuracy;

  /// Server rule: `easy` | `medium` | `hard` — for adaptive quiz load.
  final String suggestedDifficulty;

  @override
  List<Object?> get props => <Object?>[
        categoryId,
        categoryName,
        sessionsPlayed,
        questionsAnswered,
        correctAnswers,
        accuracy,
        suggestedDifficulty,
      ];
}
