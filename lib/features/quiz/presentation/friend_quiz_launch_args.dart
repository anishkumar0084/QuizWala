import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';

/// Passed as [GoRouterState.extra] for `/home/friend-quiz`.
class FriendQuizLaunchArgs {
  const FriendQuizLaunchArgs({
    required this.inviteCode,
    required this.categoryId,
    required this.questions,
  });

  final String inviteCode;
  final String categoryId;
  final List<QuestionEntity> questions;
}
