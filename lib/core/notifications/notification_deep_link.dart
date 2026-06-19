/// Routes FCM / inbox may navigate to (keep in sync with [GoRouter] redirects).
bool isNebulaQuizNotificationRoute(String route) {
  if (route.isEmpty) {
    return false;
  }
  if (route == '/' ||
      route.startsWith('/home') ||
      route == '/login' ||
      route == '/register' ||
      route == '/account-required' ||
      route == '/onboarding' ||
      route == '/study-goal') {
    return true;
  }
  return false;
}
