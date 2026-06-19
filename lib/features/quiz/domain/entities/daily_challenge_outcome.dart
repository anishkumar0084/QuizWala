import 'package:equatable/equatable.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';

sealed class DailyChallengeOutcome extends Equatable {
  const DailyChallengeOutcome();

  @override
  List<Object?> get props => <Object?>[];
}

final class DailyChallengeAlreadyDone extends DailyChallengeOutcome {
  const DailyChallengeAlreadyDone();
}

final class DailyChallengeQuestions extends DailyChallengeOutcome {
  const DailyChallengeQuestions(this.questions);

  final List<QuestionEntity> questions;

  @override
  List<Object?> get props => <Object?>[questions];
}
