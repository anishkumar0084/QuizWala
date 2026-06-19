/// Snapshot for the result screen (safe to pass via [GoRouter] `extra`).
class QuizReviewItem {
  const QuizReviewItem({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.userChoiceIndex,
    required this.questionId,
    this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;

  /// Selected option index, or `-1` if time ran out; `null` if never set.
  final int? userChoiceIndex;
  final String? explanation;
  final String questionId;

  bool get isSkipped => userChoiceIndex == null || userChoiceIndex! < 0;

  bool get isCorrect =>
      !isSkipped && userChoiceIndex != null && userChoiceIndex == correctIndex;
}
