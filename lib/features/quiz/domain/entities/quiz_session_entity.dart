import 'package:equatable/equatable.dart';

class QuizSessionEntity extends Equatable {
  const QuizSessionEntity({
    required this.categoryId,
    required this.score,
    required this.correctCount,
    required this.totalQuestions,
  });

  final String categoryId;
  final int score;
  final int correctCount;
  final int totalQuestions;

  @override
  List<Object?> get props => <Object?>[categoryId, score, correctCount, totalQuestions];
}
