# QuizWala — Cursor AI Master Setup Prompt

> Copy karo aur Cursor AI mein paste karo. Yeh prompt ek complete, production-ready Flutter project setup karega.

---

## PROMPT (Cursor AI mein paste karo)

```
You are a senior Flutter architect. Create a complete, production-grade Flutter project 
for "QuizWala" — an AI-powered quiz app for the Indian market.

App Package: com.quizwala.dailyquiz
Flutter Version: 3.x (latest stable)
Target: Android (primary) + iOS

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
ARCHITECTURE: Clean Architecture + Feature-First
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Use Clean Architecture with Feature-First folder structure:

lib/
├── main.dart
├── app/
│   ├── app.dart                    # Root widget, theme setup
│   ├── router/
│   │   ├── app_router.dart         # GoRouter config
│   │   └── route_names.dart        # All route constants
│   └── theme/
│       ├── app_theme.dart          # ThemeData light + dark
│       ├── app_colors.dart         # Color palette constants
│       ├── app_text_styles.dart    # TextStyle definitions
│       └── app_dimensions.dart     # Spacing, radius constants
│
├── core/
│   ├── constants/
│   │   ├── api_constants.dart      # Base URLs, endpoints
│   │   ├── app_constants.dart      # App-wide constants
│   │   └── storage_keys.dart       # SharedPreferences keys
│   ├── di/
│   │   └── injection.dart          # GetIt service locator setup
│   ├── error/
│   │   ├── failures.dart           # Failure sealed classes
│   │   └── exceptions.dart         # Custom exceptions
│   ├── network/
│   │   ├── api_client.dart         # Dio client with interceptors
│   │   ├── network_info.dart       # Connectivity checker
│   │   └── interceptors/
│   │       ├── auth_interceptor.dart
│   │       ├── logging_interceptor.dart
│   │       └── error_interceptor.dart
│   ├── storage/
│   │   ├── local_storage.dart      # SharedPreferences wrapper
│   │   └── secure_storage.dart     # FlutterSecureStorage wrapper
│   ├── utils/
│   │   ├── date_utils.dart
│   │   ├── string_utils.dart
│   │   └── validators.dart
│   └── widgets/
│       ├── common/
│       │   ├── qw_button.dart          # QuizWala custom button
│       │   ├── qw_text_field.dart      # Custom text input
│       │   ├── qw_loading.dart         # Loading indicator
│       │   ├── qw_error_widget.dart    # Error state widget
│       │   └── qw_empty_widget.dart    # Empty state widget
│       └── ads/
│           ├── banner_ad_widget.dart
│           └── rewarded_ad_service.dart
│
├── features/
│   ├── splash/
│   │   └── presentation/
│   │       └── splash_screen.dart
│   │
│   ├── onboarding/
│   │   └── presentation/
│   │       ├── onboarding_screen.dart
│   │       └── widgets/
│   │           └── onboarding_page_widget.dart
│   │
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   ├── auth_remote_datasource.dart
│   │   │   │   └── auth_local_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── user_model.dart
│   │   │   └── repositories/
│   │   │       └── auth_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── user_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository.dart
│   │   │   └── usecases/
│   │   │       ├── login_usecase.dart
│   │   │       ├── register_usecase.dart
│   │   │       └── logout_usecase.dart
│   │   └── presentation/
│   │       ├── state/
│   │       │   ├── auth_state.dart
│   │       ├── auth_notifier.dart
│   │       ├── login_screen.dart
│   │       ├── register_screen.dart
│   │       └── widgets/
│   │           └── auth_form_widget.dart
│   │
│   ├── home/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── category_remote_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── category_model.dart
│   │   │   └── repositories/
│   │   │       └── category_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── category_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── category_repository.dart
│   │   │   └── usecases/
│   │   │       └── get_categories_usecase.dart
│   │   └── presentation/
│   │       ├── state/
│   │       │   ├── home_state.dart
│   │       ├── home_notifier.dart
│   │       ├── home_screen.dart
│   │       └── widgets/
│   │           ├── category_card_widget.dart
│   │           ├── daily_challenge_banner.dart
│   │           └── streak_widget.dart
│   │
│   ├── quiz/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── quiz_remote_datasource.dart
│   │   │   ├── models/
│   │   │   │   ├── question_model.dart
│   │   │   │   └── quiz_session_model.dart
│   │   │   └── repositories/
│   │   │       └── quiz_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── question_entity.dart
│   │   │   │   └── quiz_session_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── quiz_repository.dart
│   │   │   └── usecases/
│   │   │       ├── get_questions_usecase.dart
│   │   │       └── submit_score_usecase.dart
│   │   └── presentation/
│   │       ├── state/
│   │       │   ├── quiz_state.dart
│   │       ├── quiz_notifier.dart
│   │       ├── quiz_screen.dart
│   │       ├── result_screen.dart
│   │       └── widgets/
│   │           ├── question_card_widget.dart
│   │           ├── option_tile_widget.dart
│   │           ├── timer_widget.dart
│   │           └── progress_bar_widget.dart
│   │
│   ├── leaderboard/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── leaderboard_remote_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── leaderboard_model.dart
│   │   │   └── repositories/
│   │   │       └── leaderboard_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── leaderboard_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── leaderboard_repository.dart
│   │   │   └── usecases/
│   │   │       └── get_leaderboard_usecase.dart
│   │   └── presentation/
│   │       ├── state/
│   │       │   ├── leaderboard_state.dart
│   │       ├── leaderboard_notifier.dart
│   │       ├── leaderboard_screen.dart
│   │       └── widgets/
│   │           └── rank_tile_widget.dart
│   │
│   └── profile/
│       ├── data/
│       │   ├── datasources/
│       │   │   └── profile_remote_datasource.dart
│       │   ├── models/
│       │   │   └── profile_model.dart
│       │   └── repositories/
│       │       └── profile_repository_impl.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   └── profile_entity.dart
│       │   ├── repositories/
│       │   │   └── profile_repository.dart
│       │   └── usecases/
│       │       └── get_profile_usecase.dart
│       └── presentation/
│           ├── state/
│           │   ├── profile_state.dart
│           ├── profile_notifier.dart
│           ├── profile_screen.dart
│           └── widgets/
│               ├── stats_card_widget.dart
│               └── achievement_tile_widget.dart
│
└── l10n/
    ├── app_en.arb              # English strings
    └── app_hi.arb              # Hindi strings

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
PUBSPEC.YAML — ALL DEPENDENCIES
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Create pubspec.yaml with these exact dependencies:

name: quizwala
description: QuizWala - Daily AI Brain Quiz App
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'
  flutter: '>=3.10.0'

dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter

  # State Management
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5

  # Navigation
  go_router: ^12.0.0

  # Dependency Injection
  get_it: ^7.6.4
  injectable: ^2.3.2

  # Network
  dio: ^5.3.3
  connectivity_plus: ^5.0.1

  # Local Storage
  shared_preferences: ^2.2.2
  flutter_secure_storage: ^9.0.0

  # UI Components
  flutter_animate: ^4.3.0
  cached_network_image: ^3.3.0
  shimmer: ^3.0.0
  lottie: ^2.7.0
  fl_chart: ^0.65.0

  # Ads
  google_mobile_ads: ^4.0.0

  # Utils
  dartz: ^0.10.1
  intl: ^0.18.1
  logger: ^2.0.2+1
  package_info_plus: ^5.0.1

  # Notifications
  flutter_local_notifications: ^16.2.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  build_runner: ^2.4.7
  injectable_generator: ^2.4.1
  bloc_test: ^9.1.5
  mocktail: ^1.0.1

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
WHAT TO GENERATE (FILE BY FILE)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Generate ALL of these files with complete, working code:

1. main.dart
   - WidgetsFlutterBinding.ensureInitialized()
   - GetIt injection setup
   - BlocObserver setup for logging
   - SystemChrome (portrait only, status bar style)
   - runApp(QuizWalaApp())

2. app/app.dart
   - MaterialApp.router with GoRouter
   - Light + Dark theme support
   - Localization delegates (English + Hindi)
   - BlocProvider wrappers for global cubits

3. app/router/app_router.dart
   - GoRouter with these routes:
     / → SplashScreen
     /onboarding → OnboardingScreen
     /login → LoginScreen
     /register → RegisterScreen
     /home → HomeScreen (ShellRoute with bottom nav)
     /home/quiz/:categoryId → QuizScreen
     /home/result → ResultScreen
     /home/leaderboard → LeaderboardScreen
     /home/profile → ProfileScreen
   - Redirect logic: if not logged in → /login
   - Custom page transitions (fade + slide)

4. app/theme/app_colors.dart
   - Primary: #6C63FF (purple-blue — energetic, quiz feel)
   - Secondary: #FF6B6B (coral red — for correct/wrong answers)
   - Accent: #FFD93D (yellow — for streaks, rewards)
   - Success: #6BCB77
   - Error: #FF6B6B
   - Background light: #F8F9FF
   - Background dark: #0F0F1A
   - Card light: #FFFFFF
   - Card dark: #1A1A2E
   - Text primary light: #1A1A2E
   - Text primary dark: #F8F9FF

5. app/theme/app_theme.dart
   - Full ThemeData for light mode
   - Full ThemeData for dark mode
   - Custom AppBarTheme, CardTheme, ElevatedButtonTheme
   - Google Fonts: Poppins (headings) + Nunito (body)

6. core/di/injection.dart
   - GetIt singleton setup
   - Register: ApiClient, LocalStorage, SecureStorage
   - Register all repositories and usecases
   - Register all cubits as factories

7. core/network/api_client.dart
   - Dio with BaseOptions
   - BaseUrl from ApiConstants
   - 30 second timeout
   - AuthInterceptor (attach JWT token)
   - LoggingInterceptor (only in debug)
   - ErrorInterceptor (handle 401, 500, network errors)
   - Method wrappers: get(), post(), put(), delete()

8. core/error/failures.dart
   - Sealed class Failure
   - ServerFailure, NetworkFailure, CacheFailure, AuthFailure
   - Each with message and code

9. features/auth/domain/entities/user_entity.dart
   - Equatable
   - id, name, email, avatar, totalScore, streak, createdAt

10. features/auth/data/models/user_model.dart
    - Extends UserEntity
    - fromJson(), toJson()
    - copyWith()

11. features/auth/presentation/cubit/auth_cubit.dart
    - States: AuthInitial, AuthLoading, AuthAuthenticated, AuthUnauthenticated, AuthError
    - login(email, password)
    - register(name, email, password)
    - logout()
    - checkAuthStatus() — on app start

12. features/quiz/domain/entities/question_entity.dart
    - id, question, options (List<String>), correctIndex
    - difficulty (enum: easy/medium/hard)
    - explanation, categoryId

13. features/quiz/presentation/cubit/quiz_cubit.dart
    - States: QuizInitial, QuizLoading, QuizInProgress, QuizCompleted, QuizError
    - loadQuestions(categoryId, difficulty)
    - answerQuestion(selectedIndex) — with timer tracking
    - nextQuestion()
    - completeQuiz()
    - Timer logic: 30 seconds per question, auto-advance on timeout

14. core/widgets/common/qw_button.dart
    - Primary button (filled, purple)
    - Secondary button (outlined)
    - Text button
    - Loading state (shows CircularProgressIndicator)
    - Disabled state
    - All with smooth animation on tap

15. android/app/build.gradle
    - applicationId "com.quizwala.dailyquiz"
    - minSdkVersion 21
    - targetSdkVersion 34
    - multiDex enabled

16. .env.example file:
    API_BASE_URL=https://api.quizwala.in/v1
    GEMINI_API_KEY=your_key_here
    ADMOB_APP_ID_ANDROID=ca-app-pub-xxxxxxxx~xxxxxxxx
    ADMOB_BANNER_ID=ca-app-pub-xxxxxxxx/xxxxxxxx
    ADMOB_INTERSTITIAL_ID=ca-app-pub-xxxxxxxx/xxxxxxxx
    ADMOB_REWARDED_ID=ca-app-pub-xxxxxxxx/xxxxxxxx

17. analysis_options.yaml
    - flutter_lints rules
    - Additional strict rules:
      prefer_final_locals: true
      avoid_print: true
      always_use_package_imports: true

18. .gitignore
    - Standard Flutter gitignore
    - Add: .env, *.keystore, google-services.json, 
      GoogleService-Info.plist, /build, .dart_tool

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
CODING STANDARDS — FOLLOW STRICTLY
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Every file has a single responsibility
2. No business logic in UI widgets — only in Notifiers/UseCases
3. All API calls through Repository pattern only
4. Use Either<Failure, Success> from dartz for all results
5. All entities are Equatable + immutable
6. All strings in l10n arb files (no hardcoded strings in widgets)
7. Every widget file max 150 lines — split if longer
8. Barrel exports: each feature has index.dart export file
9. All colors from AppColors only — no hardcoded hex in widgets
10. All spacing from AppDimensions only — no hardcoded numbers

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
AFTER GENERATING FILES, ALSO DO:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Run: flutter pub get
2. Run: flutter pub run build_runner build --delete-conflicting-outputs
3. Verify: flutter analyze (should show 0 errors)
4. Create README.md with:
   - Project setup instructions
   - Architecture explanation
   - How to run locally
   - Environment variables setup
   - Folder structure explanation

Generate all files now with complete, working, production-ready Dart code.
Do not use placeholder comments like "// TODO implement" — 
write the actual implementation for every file.
```

---

## Cursor AI Ko Dene Ke Baad Yeh Bolo

Pehla prompt ke baad, yeh follow-up prompts use karo:

```
# Screen by screen ke liye:
"Now generate the complete HomeScreen with 
category grid, daily challenge banner, and 
streak widget. Use the AppColors and AppDimensions 
we defined. Make it visually stunning."
```

```
# Quiz screen ke liye:
"Now generate the QuizScreen with animated 
question cards, 4 option tiles with correct/wrong 
color feedback, 30-second countdown timer, 
and progress bar. Smooth animations on answer select."
```

```
# Jab koi error aaye:
"Fix this error while keeping the same 
architecture pattern. Do not change folder 
structure or state management approach."
```

---

## Zaruri Notes

| Cheez | Status |
|---|---|
| State Management | Riverpod (Notifier) — modern standard |
| Architecture | Clean Architecture — scalable, testable |
| DI | GetIt + Injectable — type-safe |
| Navigation | GoRouter — officially recommended by Google |
| Network | Dio — best for interceptors + error handling |
| Error Handling | dartz Either — functional, no null crashes |

---


