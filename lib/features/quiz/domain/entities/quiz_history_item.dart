import 'package:equatable/equatable.dart';

/// One row from `GET /quiz/history` (non–practice-review sessions).
class QuizHistoryItem extends Equatable {
  const QuizHistoryItem({
    required this.id,
    this.categoryName,
    required this.score,
    required this.correctCount,
    required this.totalQuestions,
    required this.isDailyChallenge,
    this.completedAt,
  });

  final String id;
  final String? categoryName;
  final int score;
  final int correctCount;
  final int totalQuestions;
  final bool isDailyChallenge;
  final DateTime? completedAt;

  @override
  List<Object?> get props => <Object?>[
        id,
        categoryName,
        score,
        correctCount,
        totalQuestions,
        isDailyChallenge,
        completedAt,
      ];
}
