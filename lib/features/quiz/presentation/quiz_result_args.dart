import 'package:nebula_quiz_ai/features/quiz/domain/entities/friend_challenge_entities.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/quiz_review_item.dart';

class QuizResultArgs {
  const QuizResultArgs({
    required this.categoryId,
    required this.score,
    required this.correctCount,
    required this.totalQuestions,
    this.review = const <QuizReviewItem>[],
    this.friendResult,
  });

  final String categoryId;
  final int score;
  final int correctCount;
  final int totalQuestions;
  final List<QuizReviewItem> review;
  final FriendSubmitResult? friendResult;
}
