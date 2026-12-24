import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/app/router/app_navigator_keys.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/account_required_screen.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/login_screen.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/forgot_password_screen.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/register_screen.dart';
import 'package:nebula_quiz_ai/features/home/presentation/home_shell.dart';
import 'package:nebula_quiz_ai/features/home/presentation/home_screen.dart';
import 'package:nebula_quiz_ai/features/notifications/presentation/notifications_screen.dart';
import 'package:nebula_quiz_ai/features/leaderboard/presentation/leaderboard_screen.dart';
import 'package:nebula_quiz_ai/features/onboarding/presentation/onboarding_screen.dart';
import 'package:nebula_quiz_ai/features/onboarding/presentation/study_goal_screen.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_screen.dart';
import 'package:nebula_quiz_ai/features/quests/presentation/quests_screen.dart';
import 'package:nebula_quiz_ai/features/battle/presentation/battle_screen.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/friend_quiz_launch_args.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/quiz_screen.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/result_screen.dart';
import 'package:nebula_quiz_ai/features/splash/presentation/splash_screen.dart';
import 'package:nebula_quiz_ai/features/battle/presentation/live_battle_play_screen.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/core/constants/feature_flags.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/galaxy_more/presentation/galaxy_more_pages.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/settings_galaxy_page.dart';

GoRouter createAppRouter(Ref ref, Listenable refreshListenable) {
  return GoRouter(
    navigatorKey: appRootNavigatorKey,
    observers: <NavigatorObserver>[
      FirebaseAnalyticsObserver(analytics: FirebaseAnalytics.instance),
    ],
    initialLocation: '/',
    refreshListenable: refreshListenable,
    redirect: (BuildContext context, GoRouterState state) {
      final String path = state.uri.path;
      final AdRuntimeConfig remote = ref.read(adRuntimeConfigProvider);

      if (path == '/home/battle' && !remote.battleEnabled) {
        return '/home';
      }
      if ((path == '/home/quests' || path.startsWith('/home/quests/')) && !remote.questsEnabled) {
        return '/home';
      }
      if (path == '/home/shop' && !remote.shopEnabled) {
        return '/home/profile';
      }
      if (path == '/home/search' &&
          !remote.globalSearchEnabled &&
          !FeatureFlags.globalSearchEnabled) {
        return '/home';
      }
      if (path == '/home/subscription' &&
          !remote.premiumSubscriptionEnabled &&
          !FeatureFlags.premiumSubscriptionEnabled) {
        return '/home';
      }

      final bool publicAuthScreens = path == '/login' ||
          path == '/register' ||
          path == '/forgot-password' ||
          path == '/account-required';
      final bool publicEntry = path == '/' || path == '/onboarding' || path == '/study-goal' || publicAuthScreens;
      final AuthState auth = ref.read(authNotifierProvider);

      if (auth is AuthAuthenticated) {
        if (publicAuthScreens) {
          return '/home';
        }
        return null;
      }

      if (publicEntry) {
        return null;
      }

      if (auth is AuthLoading) {
        return '/';
      }

      if (auth is AuthUnauthenticated || auth is AuthInitial) {
        return '/login';
      }

      if (auth is AuthError) {
        return '/login';
      }
      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        pageBuilder: (BuildContext context, GoRouterState state) {
          return _fadeSlidePage(state: state, child: const SplashScreen());
        },
      ),
      GoRoute(
        path: '/onboarding',
        pageBuilder: (BuildContext context, GoRouterState state) {
          return _fadeSlidePage(state: state, child: const OnboardingScreen());
        },
      ),
      GoRoute(
        path: '/study-goal',
        pageBuilder: (BuildContext context, GoRouterState state) {
          return _fadeSlidePage(state: state, child: const StudyGoalScreen());
        },
      ),
      GoRoute(
        path: '/login',
        pageBuilder: (BuildContext context, GoRouterState state) {
          return _fadeSlidePage(state: state, child: const LoginScreen());
        },
      ),
      GoRoute(
        path: '/register',
        pageBuilder: (BuildContext context, GoRouterState state) {
          return _fadeSlidePage(state: state, child: const RegisterScreen());
        },
      ),
      GoRoute(
        path: '/forgot-password',
        pageBuilder: (BuildContext context, GoRouterState state) {
          return _fadeSlidePage(state: state, child: const ForgotPasswordScreen());
        },
      ),
      GoRoute(
        path: '/account-required',
        pageBuilder: (BuildContext context, GoRouterState state) {
          return _fadeSlidePage(state: state, child: const AccountRequiredScreen());
        },
      ),
      ShellRoute(
        builder: (BuildContext context, GoRouterState state, Widget child) {
          return HomeShell(
            location: state.uri.path,
            child: child,
          );
        },
        routes: <RouteBase>[
          GoRoute(
            path: '/home',
            pageBuilder: (BuildContext context, GoRouterState state) {
              return _fadeSlidePage(state: state, child: const HomeScreen());
            },
            routes: <RouteBase>[
              GoRoute(
                path: 'quiz/:categoryId',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const QuizScreen());
                },
              ),
              GoRoute(
                path: 'daily-quiz',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const QuizScreen());
                },
              ),
              GoRoute(
                path: 'practice-mistakes',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const QuizScreen());
                },
              ),
              GoRoute(
                path: 'friend-quiz',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  final Object? extra = state.extra;
                  if (extra is! FriendQuizLaunchArgs) {
                    return _fadeSlidePage(
                      state: state,
                      child: const Scaffold(
                        body: Center(child: Text('Invalid friend quiz launch')),
                      ),
                    );
                  }
                  return _fadeSlidePage(state: state, child: const QuizScreen());
                },
              ),
              GoRoute(
                path: 'result',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const ResultScreen());
                },
              ),
              GoRoute(
                path: 'leaderboard',
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const LeaderboardScreen());
                },
              ),
              GoRoute(
                path: 'quests',
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const QuestsScreen());
                },
              ),
              GoRoute(
                path: 'battle',
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const BattleScreen());
                },
              ),
              GoRoute(
                path: 'profile',
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const ProfileScreen());
                },
              ),
              GoRoute(
                path: 'settings',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const SettingsGalaxyPage());
                },
              ),
              GoRoute(
                path: 'notifications',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const NotificationsScreen());
                },
              ),
              GoRoute(
                path: 'shop',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const ShopGalaxyPage());
                },
              ),
              GoRoute(
                path: 'search',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const SearchGalaxyPage());
                },
              ),
              GoRoute(
                path: 'achievements',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const AchievementsGalaxyPage());
                },
              ),
              GoRoute(
                path: 'stats',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const StatsGalaxyPage());
                },
              ),
              GoRoute(
                path: 'friend-profile/:userId',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  final String userId = state.pathParameters['userId'] ?? '';
                  return _fadeSlidePage(state: state, child: FriendProfileGalaxyPage(userId: userId));
                },
              ),
              GoRoute(
                path: 'live-battle',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const LiveBattlePlayScreen());
                },
              ),
              GoRoute(
                path: 'language',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const LanguageGalaxyPage());
                },
              ),
              GoRoute(
                path: 'terms',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const TermsGalaxyPage());
                },
              ),
              GoRoute(
                path: 'help',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const HelpGalaxyPage());
                },
              ),
              GoRoute(
                path: 'edit-profile',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const EditProfileGalaxyPage());
                },
              ),
              GoRoute(
                path: 'subscription',
                parentNavigatorKey: appRootNavigatorKey,
                pageBuilder: (BuildContext context, GoRouterState state) {
                  return _fadeSlidePage(state: state, child: const SubscriptionGalaxyPage());
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

CustomTransitionPage<void> _fadeSlidePage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    transitionDuration: QuizGalaxyTokens.transitionScreen,
    reverseTransitionDuration: QuizGalaxyTokens.transitionOpacity,
    child: child,
    transitionsBuilder: (
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child,
    ) {
      final Animation<double> curved = CurvedAnimation(
        parent: animation,
        curve: QuizGalaxyTokens.screenCurve,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(begin: const Offset(0.04, 0), end: Offset.zero).animate(curved),
          child: child,
        ),
      );
    },
  );
}

/// Notifies [GoRouter] when auth or remote config changes (re-runs redirect).
final class _AppRouterRefresh extends ChangeNotifier {
  void ping() => notifyListeners();
}

final appRouterRefreshProvider = Provider<_AppRouterRefresh>((Ref ref) {
  final _AppRouterRefresh notifier = _AppRouterRefresh();
  ref.listen<AuthState>(authNotifierProvider, (_, __) => notifier.ping());
  final AdRuntimeConfig cfg = ref.read(adRuntimeConfigProvider);
  void onConfigChanged() => notifier.ping();
  cfg.addListener(onConfigChanged);
  ref.onDispose(() => cfg.removeListener(onConfigChanged));
  return notifier;
});

final goRouterProvider = Provider<GoRouter>((Ref ref) {
  final _AppRouterRefresh refresh = ref.watch(appRouterRefreshProvider);
  return createAppRouter(ref, refresh);
});
