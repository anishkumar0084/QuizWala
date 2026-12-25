import 'dart:async' show unawaited;
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/core/analytics/analytics_service.dart';
import 'package:nebula_quiz_ai/core/app_rating/app_rating_service.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/device/device_id_service.dart';
import 'package:nebula_quiz_ai/core/network/api_client.dart';
import 'package:nebula_quiz_ai/core/network/interceptors/auth_interceptor.dart';
import 'package:nebula_quiz_ai/core/network/interceptors/device_id_interceptor.dart';
import 'package:nebula_quiz_ai/core/network/interceptors/error_interceptor.dart';
import 'package:nebula_quiz_ai/core/network/network_info.dart';
import 'package:nebula_quiz_ai/core/network/token_refresh_service.dart';
import 'package:nebula_quiz_ai/core/notifications/daily_reminder_service.dart';
import 'package:nebula_quiz_ai/core/notifications/push_token_sync_service.dart';
import 'package:nebula_quiz_ai/core/storage/local_storage.dart';
import 'package:nebula_quiz_ai/core/storage/secure_storage.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/interstitial_ad_service.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/rewarded_ad_service.dart';
import 'package:nebula_quiz_ai/core/security/google_auth_service.dart';
import 'package:nebula_quiz_ai/features/auth/auth_design_bypass.dart';
import 'package:nebula_quiz_ai/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:nebula_quiz_ai/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:nebula_quiz_ai/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:nebula_quiz_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:nebula_quiz_ai/features/auth/domain/entities/user_entity.dart';
import 'package:nebula_quiz_ai/features/auth/domain/usecases/login_usecase.dart';
import 'package:nebula_quiz_ai/features/auth/domain/usecases/logout_usecase.dart';
import 'package:nebula_quiz_ai/features/auth/domain/usecases/register_usecase.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/home/data/datasources/category_remote_datasource.dart';
import 'package:nebula_quiz_ai/features/home/data/repositories/category_repository_impl.dart';
import 'package:nebula_quiz_ai/features/home/domain/repositories/category_repository.dart';
import 'package:nebula_quiz_ai/features/home/domain/usecases/get_categories_usecase.dart';
import 'package:nebula_quiz_ai/features/leaderboard/data/datasources/leaderboard_remote_datasource.dart';
import 'package:nebula_quiz_ai/features/leaderboard/data/repositories/leaderboard_repository_impl.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/repositories/leaderboard_repository.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/usecases/get_leaderboard_usecase.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/usecases/get_my_rank_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:nebula_quiz_ai/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:nebula_quiz_ai/features/profile/domain/repositories/profile_repository.dart';
import 'package:nebula_quiz_ai/features/profile/domain/usecases/claim_daily_reward_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/domain/usecases/get_achievements_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/domain/usecases/update_profile_fields_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/domain/usecases/update_profile_name_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/domain/usecases/upload_profile_avatar_usecase.dart';
import 'package:nebula_quiz_ai/features/quiz/data/datasources/quiz_remote_datasource.dart';
import 'package:nebula_quiz_ai/features/search/data/datasources/search_remote_datasource.dart';
import 'package:nebula_quiz_ai/features/quiz/data/repositories/quiz_repository_impl.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/repositories/quiz_repository.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/usecases/get_category_stats_usecase.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/usecases/get_daily_challenge_usecase.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/usecases/get_quiz_history_usecase.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/usecases/get_questions_usecase.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/usecases/submit_score_usecase.dart';

part 'dependency_providers.g.dart';

/// Overridden in [bootstrapRiverpodContainer] after [SharedPreferences.getInstance].
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) {
  throw StateError(
    'sharedPreferencesProvider must be overridden — await bootstrapRiverpodContainer() in main.',
  );
}

@Riverpod(keepAlive: true)
LocalStorage localStorage(Ref ref) {
  return LocalStorageImpl(ref.watch(sharedPreferencesProvider));
}

@Riverpod(keepAlive: true)
SecureStorage secureStorage(Ref ref) => SecureStorageImpl();

@Riverpod(keepAlive: true)
Connectivity connectivity(Ref ref) => Connectivity();

@Riverpod(keepAlive: true)
NetworkInfo networkInfo(Ref ref) {
  return NetworkInfoImpl(ref.watch(connectivityProvider));
}

@Riverpod(keepAlive: true)
DeviceIdService deviceIdService(Ref ref) {
  return DeviceIdService(ref.watch(secureStorageProvider));
}

@Riverpod(keepAlive: true)
TokenRefreshService tokenRefreshService(Ref ref) {
  return TokenRefreshService(ref.watch(secureStorageProvider));
}

@Riverpod(keepAlive: true)
AuthLocalDataSource authLocalDataSource(Ref ref) {
  return AuthLocalDataSourceImpl(
    ref.watch(secureStorageProvider),
    ref.watch(localStorageProvider),
  );
}

@Riverpod(keepAlive: true)
DeviceIdInterceptor deviceIdInterceptor(Ref ref) {
  return DeviceIdInterceptor(ref.watch(deviceIdServiceProvider));
}

@Riverpod(keepAlive: true)
AuthInterceptor authInterceptor(Ref ref) {
  return AuthInterceptor(ref.watch(secureStorageProvider));
}

@Riverpod(keepAlive: true, name: 'authNotifierProvider')
class AuthNotifier extends _$AuthNotifier {
  LoginUseCase get _loginUseCase => ref.read(loginUseCaseProvider);
  RegisterUseCase get _registerUseCase => ref.read(registerUseCaseProvider);
  LogoutUseCase get _logoutUseCase => ref.read(logoutUseCaseProvider);
  AuthRepository get _authRepository => ref.read(authRepositoryProvider);
  GoogleAuthService get _googleAuthService => ref.read(googleAuthServiceProvider);

  @override
  AuthState build() {
    return const AuthInitial();
  }

  Future<void> _safeRcLogIn(String userId) async {
    if (kIsWeb || (!Platform.isAndroid && !Platform.isIOS)) return;
    try {
      await Purchases.logIn(userId);
    } catch (e) {
      debugPrint('RevenueCat logIn failed: $e');
    }
  }

  Future<void> _safeRcLogOut() async {
    if (kIsWeb || (!Platform.isAndroid && !Platform.isIOS)) return;
    try {
      await Purchases.logOut();
    } catch (e) {
      debugPrint('RevenueCat logOut failed: $e');
    }
  }

  Future<void> checkAuthStatus() async {
    state = const AuthLoading();
    final result = await _authRepository.currentUser();
    result.fold(
      (failure) => state = AuthError(failure.message),
      (user) {
        if (user == null) {
          state = const AuthUnauthenticated();
        } else {
          state = AuthAuthenticated(user);
          // Sync user identity with RevenueCat
          unawaited(_safeRcLogIn(user.id));
        }
      },
    );
  }

  Future<void> login(String email, String password) async {
    if (kAuthDesignBypass) {
      state = const AuthLoading();
      await Future<void>.delayed(const Duration(milliseconds: 200));
      final String e = email.trim();
      final String local = e.split('@').first;
      final String displayName = local.isEmpty
          ? 'Riya'
          : (local.length == 1 ? local.toUpperCase() : '${local[0].toUpperCase()}${local.substring(1)}');
      final UserEntity mockUser = UserEntity(
        id: 'design-preview',
        name: displayName,
        email: e.isEmpty ? 'demo@quizgalaxy.app' : e,
        targetExam: 'neet',
      );
      state = AuthAuthenticated(mockUser);
      unawaited(_safeRcLogIn(mockUser.id));
      return;
    }
    state = const AuthLoading();
    final result = await _loginUseCase(email: email, password: password);
    result.fold(
      (failure) => state = AuthError(failure.message),
      (user) {
        state = AuthAuthenticated(user);
        unawaited(_safeRcLogIn(user.id));
      },
    );
  }

  Future<void> register(String name, String email, String password, {String? targetExam}) async {
    if (kAuthDesignBypass) {
      state = const AuthLoading();
      await Future<void>.delayed(const Duration(milliseconds: 220));
      final String n = name.trim().isEmpty ? 'Riya' : name.trim();
      final String em = email.trim().isEmpty ? 'demo@quizgalaxy.app' : email.trim();
      final UserEntity mockUser = UserEntity(
        id: 'design-preview',
        name: n,
        email: em,
        targetExam: 'neet',
      );
      state = AuthAuthenticated(mockUser);
      unawaited(_safeRcLogIn(mockUser.id));
      return;
    }
    state = const AuthLoading();
    final result = await _registerUseCase(name: name, email: email, password: password, targetExam: targetExam);
    result.fold(
      (failure) => state = AuthError(failure.message),
      (user) {
        state = AuthAuthenticated(user);
        unawaited(_safeRcLogIn(user.id));
      },
    );
  }

  Future<void> logout() async {
    state = const AuthLoading();
    final result = await _logoutUseCase();
    result.fold(
      (failure) => state = AuthError(failure.message),
      (_) {
        state = const AuthUnauthenticated();
        // Clear user identity in RevenueCat
        unawaited(_safeRcLogOut());
      },
    );
  }

  Future<void> signInWithGoogle() async {
    if (kAuthDesignBypass) {
      state = const AuthLoading();
      await Future<void>.delayed(const Duration(milliseconds: 300));
      const UserEntity mockUser = UserEntity(
        id: 'design-preview-google',
        name: 'Google User',
        email: 'google@quizgalaxy.app',
        targetExam: 'neet',
      );
      state = const AuthAuthenticated(mockUser);
      unawaited(_safeRcLogIn(mockUser.id));
      return;
    }
    
    state = const AuthLoading();
    final result = await _googleAuthService.signIn();
    
    if (result == null) {
      state = const AuthUnauthenticated(); // User cancelled or error occurred silently
      return;
    }
    
    final String? pendingExam = await ref.read(localStorageProvider).getString(StorageKeys.pendingTargetExam) ??
        await ref.read(localStorageProvider).getString(StorageKeys.userTargetExam);
    final repoResult = await _authRepository.googleSignIn(result.idToken, targetExam: pendingExam);
    repoResult.fold(
      (failure) => state = AuthError(failure.message),
      (user) {
        state = AuthAuthenticated(user);
        unawaited(_safeRcLogIn(user.id));
      },
    );
  }

  void syncDisplayNameFromProfile(String name) {
    unawaited(_applyDisplayName(name));
  }

  Future<void> _applyDisplayName(String name) async {
    final result = await _authRepository.updateCachedDisplayName(name);
    result.fold((_) {}, (user) {
      if (state is AuthAuthenticated) {
        state = AuthAuthenticated(user);
      }
    });
  }

  void syncProfileFields({
    required String name,
    required String targetExam,
    String? avatarUrl,
  }) {
    unawaited(_applyProfileFields(name: name, targetExam: targetExam, avatarUrl: avatarUrl));
  }

  Future<void> _applyProfileFields({
    required String name,
    required String targetExam,
    String? avatarUrl,
  }) async {
    final result = await _authRepository.mergeCachedProfileFields(
      name: name,
      targetExam: targetExam,
      avatarUrl: avatarUrl,
    );
    result.fold((_) {}, (user) {
      if (state is AuthAuthenticated) {
        state = AuthAuthenticated(user);
      }
    });
  }


  /// Updates cached user after `POST /quiz/submit` or `GET /profile/me` so streak/XP match the server.
  Future<void> applyServerUserStats({required int totalScore, required int streak}) async {
    if (kAuthDesignBypass) {
      return;
    }
    final result = await _authRepository.updateCachedUserStats(totalScore: totalScore, streak: streak);
    result.fold((_) {}, (UserEntity user) {
      if (state is AuthAuthenticated) {
        state = AuthAuthenticated(user);
      }
    });
  }
}

@Riverpod(keepAlive: true)
ErrorInterceptor errorInterceptor(Ref ref) {
  return ErrorInterceptor(
    onUnauthorized: () async {
      await ref.read(authRepositoryProvider).logout();
      ref.read(authNotifierProvider.notifier).checkAuthStatus();
    },
  );
}

@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) {
  return ApiClient(
    deviceIdInterceptor: ref.watch(deviceIdInterceptorProvider),
    authInterceptor: ref.watch(authInterceptorProvider),
    errorInterceptor: ref.watch(errorInterceptorProvider),
    tokenRefreshService: ref.watch(tokenRefreshServiceProvider),
  );
}

@Riverpod(keepAlive: true)
AdRuntimeConfig adRuntimeConfig(Ref ref) {
  return AdRuntimeConfig(ref.watch(sharedPreferencesProvider));
}

@Riverpod(keepAlive: true)
AuthRemoteDataSource authRemoteDataSource(Ref ref) {
  return AuthRemoteDataSourceImpl(ref.watch(apiClientProvider));
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  return AuthRepositoryImpl(
    ref.watch(authRemoteDataSourceProvider),
    ref.watch(authLocalDataSourceProvider),
    ref.watch(tokenRefreshServiceProvider),
  );
}

@Riverpod(keepAlive: true)
LoginUseCase loginUseCase(Ref ref) {
  return LoginUseCase(ref.watch(authRepositoryProvider));
}

@Riverpod(keepAlive: true)
RegisterUseCase registerUseCase(Ref ref) {
  return RegisterUseCase(ref.watch(authRepositoryProvider));
}

@Riverpod(keepAlive: true)
LogoutUseCase logoutUseCase(Ref ref) {
  return LogoutUseCase(ref.watch(authRepositoryProvider));
}

@Riverpod(keepAlive: true)
CategoryRemoteDataSource categoryRemoteDataSource(Ref ref) {
  return CategoryRemoteDataSourceImpl(ref.watch(apiClientProvider));
}

@Riverpod(keepAlive: true)
CategoryRepository categoryRepository(Ref ref) {
  return CategoryRepositoryImpl(
    ref.watch(categoryRemoteDataSourceProvider),
    ref.watch(localStorageProvider),
    ref.watch(authRepositoryProvider),
  );
}

@Riverpod(keepAlive: true)
GetCategoriesUseCase getCategoriesUseCase(Ref ref) {
  return GetCategoriesUseCase(ref.watch(categoryRepositoryProvider));
}

@Riverpod(keepAlive: true)
AnalyticsService analyticsService(Ref ref) {
  return AnalyticsService(FirebaseAnalytics.instance);
}

@Riverpod(keepAlive: true)
AppRatingService appRatingService(Ref ref) {
  return AppRatingService(ref.watch(sharedPreferencesProvider));
}

@Riverpod(keepAlive: true)
RewardedAdService rewardedAdService(Ref ref) {
  return RewardedAdService(runtime: ref.watch(adRuntimeConfigProvider));
}

@Riverpod(keepAlive: true)
InterstitialAdService interstitialAdService(Ref ref) {
  return InterstitialAdService(runtime: ref.watch(adRuntimeConfigProvider));
}

@Riverpod(keepAlive: true)
DailyReminderService dailyReminderService(Ref ref) {
  return DailyReminderService(ref.watch(sharedPreferencesProvider));
}

@Riverpod(keepAlive: true)
PushTokenSyncService pushTokenSyncService(Ref ref) {
  return PushTokenSyncService(ref.watch(apiClientProvider));
}

@Riverpod(keepAlive: true)
QuizRemoteDataSource quizRemoteDataSource(Ref ref) {
  return QuizRemoteDataSourceImpl(ref.watch(apiClientProvider));
}

@Riverpod(keepAlive: true)
QuizRepository quizRepository(Ref ref) {
  return QuizRepositoryImpl(ref.watch(quizRemoteDataSourceProvider));
}

@Riverpod(keepAlive: true)
GetQuestionsUseCase getQuestionsUseCase(Ref ref) {
  return GetQuestionsUseCase(ref.watch(quizRepositoryProvider));
}

@Riverpod(keepAlive: true)
GetDailyChallengeUseCase getDailyChallengeUseCase(Ref ref) {
  return GetDailyChallengeUseCase(ref.watch(quizRepositoryProvider));
}

@Riverpod(keepAlive: true)
SubmitScoreUseCase submitScoreUseCase(Ref ref) {
  return SubmitScoreUseCase(ref.watch(quizRepositoryProvider));
}

@Riverpod(keepAlive: true)
GetCategoryStatsUseCase getCategoryStatsUseCase(Ref ref) {
  return GetCategoryStatsUseCase(ref.watch(quizRepositoryProvider));
}

@Riverpod(keepAlive: true)
GetQuizHistoryUseCase getQuizHistoryUseCase(Ref ref) {
  return GetQuizHistoryUseCase(ref.watch(quizRepositoryProvider));
}

@Riverpod(keepAlive: true)
LeaderboardRemoteDataSource leaderboardRemoteDataSource(Ref ref) {
  return LeaderboardRemoteDataSourceImpl(ref.watch(apiClientProvider));
}

@Riverpod(keepAlive: true)
LeaderboardRepository leaderboardRepository(Ref ref) {
  return LeaderboardRepositoryImpl(ref.watch(leaderboardRemoteDataSourceProvider));
}

@Riverpod(keepAlive: true)
GetLeaderboardUseCase getLeaderboardUseCase(Ref ref) {
  return GetLeaderboardUseCase(ref.watch(leaderboardRepositoryProvider));
}

@Riverpod(keepAlive: true)
GetMyRankUseCase getMyRankUseCase(Ref ref) {
  return GetMyRankUseCase(ref.watch(leaderboardRepositoryProvider));
}

@Riverpod(keepAlive: true)
ProfileRemoteDataSource profileRemoteDataSource(Ref ref) {
  return ProfileRemoteDataSourceImpl(ref.watch(apiClientProvider));
}

@Riverpod(keepAlive: true)
SearchRemoteDataSource searchRemoteDataSource(Ref ref) {
  return SearchRemoteDataSourceImpl(ref.watch(apiClientProvider));
}

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) {
  return ProfileRepositoryImpl(ref.watch(profileRemoteDataSourceProvider));
}

@Riverpod(keepAlive: true)
GetProfileUseCase getProfileUseCase(Ref ref) {
  return GetProfileUseCase(ref.watch(profileRepositoryProvider));
}

@Riverpod(keepAlive: true)
GetAchievementsUseCase getAchievementsUseCase(Ref ref) {
  return GetAchievementsUseCase(ref.watch(profileRepositoryProvider));
}

@Riverpod(keepAlive: true)
UpdateProfileNameUseCase updateProfileNameUseCase(Ref ref) {
  return UpdateProfileNameUseCase(ref.watch(profileRepositoryProvider));
}

@Riverpod(keepAlive: true)
UpdateProfileFieldsUseCase updateProfileFieldsUseCase(Ref ref) {
  return UpdateProfileFieldsUseCase(ref.watch(profileRepositoryProvider));
}

@Riverpod(keepAlive: true)
UploadProfileAvatarUseCase uploadProfileAvatarUseCase(Ref ref) {
  return UploadProfileAvatarUseCase(ref.watch(profileRepositoryProvider));
}

@Riverpod(keepAlive: true)
ClaimDailyRewardUseCase claimDailyRewardUseCase(Ref ref) {
  return ClaimDailyRewardUseCase(ref.watch(profileRepositoryProvider));
}

@Riverpod(keepAlive: true)
GoogleAuthService googleAuthService(Ref ref) {
  return GoogleAuthService();
}
