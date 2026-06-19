abstract class RouteNames {
  RouteNames._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String studyGoal = '/study-goal';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static String quiz(String categoryId) => '/home/quiz/$categoryId';
  static const String result = '/home/result';
  static const String leaderboard = '/home/leaderboard';
  static const String profile = '/home/profile';
}
