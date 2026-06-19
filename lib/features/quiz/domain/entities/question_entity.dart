import 'package:equatable/equatable.dart';

enum QuestionDifficulty { easy, medium, hard }

class QuestionEntity extends Equatable {
  const QuestionEntity({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.difficulty,
    this.explanation,
    required this.categoryId,
  });

  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final QuestionDifficulty difficulty;
  final String? explanation;
  final String categoryId;

  @override
  List<Object?> get props => <Object?>[
    id,
    question,
    options,
    correctIndex,
    difficulty,
    explanation,
    categoryId,
  ];
}
