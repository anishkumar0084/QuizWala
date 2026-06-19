import 'package:equatable/equatable.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';

class PracticeMistakesBundle extends Equatable {
  const PracticeMistakesBundle({
    required this.categoryId,
    required this.mistakeCount,
    required this.questions,
  });

  final String? categoryId;
  final int mistakeCount;
  final List<QuestionEntity> questions;

  @override
  List<Object?> get props => <Object?>[categoryId, mistakeCount, questions];
}
