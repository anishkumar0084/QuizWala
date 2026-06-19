class AppConstants {
  AppConstants._();

  static const String appName = 'NebulaQuiz AI';
  static const Duration apiTimeout = Duration(seconds: 30);
  static const int quizSecondsPerQuestion = 30;

  /// Must match backend `QUIZ_SCORE_PER_CORRECT` (default 10).
  static const int quizScorePerCorrect = 10;

  /// Show interstitial on "Back to home" every N completed quizzes (when ad unit is configured).
  static const int interstitialEveryNQuizzes = 3;
}
