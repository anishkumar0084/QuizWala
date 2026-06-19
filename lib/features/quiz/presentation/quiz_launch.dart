import 'package:flutter/foundation.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';

/// Route-specific key for [quizNotifierProvider] (autoDispose family).
sealed class QuizLaunch {
  const QuizLaunch();
}

final class QuizLaunchCategory extends QuizLaunch {
  const QuizLaunchCategory({required this.categoryId, required this.difficulty});

  final String categoryId;
  final QuestionDifficulty difficulty;

  @override
  bool operator ==(Object other) {
    return other is QuizLaunchCategory &&
        categoryId == other.categoryId &&
        difficulty == other.difficulty;
  }

  @override
  int get hashCode => Object.hash(categoryId, difficulty);
}

final class QuizLaunchDaily extends QuizLaunch {
  const QuizLaunchDaily();

  @override
  bool operator ==(Object other) => other is QuizLaunchDaily;

  @override
  int get hashCode => 0;
}

final class QuizLaunchPracticeMistakes extends QuizLaunch {
  const QuizLaunchPracticeMistakes();

  @override
  bool operator ==(Object other) => other is QuizLaunchPracticeMistakes;

  @override
  int get hashCode => 1;
}

final class QuizLaunchFriend extends QuizLaunch {
  const QuizLaunchFriend({
    required this.inviteCode,
    required this.categoryId,
    required this.questions,
  });

  final String inviteCode;
  final String categoryId;
  final List<QuestionEntity> questions;

  @override
  bool operator ==(Object other) {
    if (other is! QuizLaunchFriend) {
      return false;
    }
    return inviteCode == other.inviteCode &&
        categoryId == other.categoryId &&
        listEquals(questions, other.questions);
  }

  @override
  int get hashCode => Object.hash(inviteCode, categoryId, Object.hashAll(questions));
}
