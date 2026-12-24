import 'dart:async' show unawaited;

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/auth/auth_design_bypass.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/home/presentation/home_notifier.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/usecases/get_my_rank_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_inventory.dart';
import 'package:nebula_quiz_ai/features/profile/domain/usecases/get_achievements_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/domain/usecases/update_profile_fields_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/domain/usecases/update_profile_name_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/domain/usecases/upload_profile_avatar_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/state/profile_state.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_achievement_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/category_stat_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/quiz_history_item.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/usecases/get_category_stats_usecase.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/usecases/get_quiz_history_usecase.dart';

part 'profile_notifier.g.dart';

@Riverpod(keepAlive: false, name: 'profileNotifierProvider')
class ProfileNotifier extends _$ProfileNotifier {
  GetProfileUseCase get _getProfileUseCase => ref.read(getProfileUseCaseProvider);
  UpdateProfileNameUseCase get _updateProfileNameUseCase => ref.read(updateProfileNameUseCaseProvider);
  UpdateProfileFieldsUseCase get _updateProfileFieldsUseCase => ref.read(updateProfileFieldsUseCaseProvider);
  UploadProfileAvatarUseCase get _uploadProfileAvatarUseCase => ref.read(uploadProfileAvatarUseCaseProvider);
  GetMyRankUseCase get _getMyRankUseCase => ref.read(getMyRankUseCaseProvider);
  GetCategoryStatsUseCase get _getCategoryStatsUseCase => ref.read(getCategoryStatsUseCaseProvider);
  GetQuizHistoryUseCase get _getQuizHistoryUseCase => ref.read(getQuizHistoryUseCaseProvider);
  GetAchievementsUseCase get _getAchievementsUseCase => ref.read(getAchievementsUseCaseProvider);

  static const ProfileLoaded _guestPreview = ProfileLoaded(
    ProfileEntity(
      name: 'Riya',
      email: 'guest@quizgalaxy.app',
      targetExam: 'general',
      totalScore: 8200,
      streak: 7,
      gamesPlayed: 24,
      gems: 48,
      dailyRewardCanClaim: true,
      dailyRewardGems: 5,
      livesCurrent: 4,
      livesMax: 5,
    ),
    weakCategories: <CategoryStatEntity>[],
    achievements: <ProfileAchievement>[],
  );

  @override
  ProfileState build() {
    ref.listen<AuthState>(authNotifierProvider, (previous, next) {
      if (previous is! AuthAuthenticated && next is AuthAuthenticated) {
        Future<void>.microtask(load);
      } else if (next is AuthUnauthenticated) {
        state = _guestPreview;
      }
    });

    final AuthState auth = ref.read(authNotifierProvider);
    if (auth is AuthLoading) {
      return const ProfileLoading();
    }
    if (kAuthDesignBypass && auth is AuthAuthenticated) {
      final user = auth.user;
      return ProfileLoaded(
        ProfileEntity(
          name: user.name,
          email: user.email,
          avatarUrl: user.avatar,
          targetExam: user.targetExam,
          memberSince: user.createdAt,
          totalScore: user.totalScore,
          streak: user.streak,
          gamesPlayed: 42,
          gems: 0,
          dailyRewardCanClaim: false,
          dailyRewardGems: 5,
          livesCurrent: 5,
          livesMax: 5,
        ),
        weakCategories: const <CategoryStatEntity>[],
        recentQuizHistory: const <QuizHistoryItem>[],
        achievements: const <ProfileAchievement>[],
        leaderboardRank: 1,
        leaderboardTotalPlayers: 100,
      );
    }
    if (kAuthDesignBypass) {
      return _guestPreview;
    }
    if (auth is AuthAuthenticated) {
      Future<void>.microtask(load);
      return const ProfileLoading();
    }
    return _guestPreview;
  }

  void _applyProfileToAuthCache(ProfileEntity profile) {
    ref.read(authNotifierProvider.notifier).syncProfileFields(
          name: profile.name,
          targetExam: profile.targetExam,
          avatarUrl: profile.avatarUrl,
        );
    unawaited(
      ref.read(localStorageProvider).setString(StorageKeys.userTargetExam, profile.targetExam),
    );
  }

  /// [silent] keeps [ProfileLoaded] visible (pull-to-refresh); returns `false` on failure.
  Future<bool> load({bool silent = false}) async {
    if (kAuthDesignBypass) {
      return true;
    }
    if (ref.read(authNotifierProvider) is! AuthAuthenticated) {
      return false;
    }

    final ProfileState? restoreOnFail = silent && state is ProfileLoaded ? state : null;

    if (!silent) {
      state = const ProfileLoading();
    }

    final result = await _getProfileUseCase();
    return await result.fold(
      (Failure failure) async {
        if (restoreOnFail != null) {
          state = restoreOnFail;
        } else {
          state = ProfileError(failure.message);
        }
        return false;
      },
      (ProfileEntity profile) async {
        final statsResult = await _getCategoryStatsUseCase();
        final List<CategoryStatEntity> weak = statsResult.fold(
          (_) => <CategoryStatEntity>[],
          (List<CategoryStatEntity> list) => list.take(3).toList(),
        );
        final List<QuizHistoryItem> history = (await _getQuizHistoryUseCase(page: 1, limit: 8)).fold(
          (_) => <QuizHistoryItem>[],
          (List<QuizHistoryItem> list) => list,
        );
        final List<ProfileAchievement> badges = (await _getAchievementsUseCase()).fold(
          (_) => <ProfileAchievement>[],
          (List<ProfileAchievement> list) => list,
        );

        int? rk;
        int? total;
        final String goal = profile.targetExam.trim().toLowerCase();
        (await _getMyRankUseCase(studyGoalSlug: goal)).fold((_) {}, (r) {
          if (r.ranked) {
            rk = r.rank;
            total = r.totalPlayers;
          } else {
            total = r.totalPlayers;
          }
        });

        state = ProfileLoaded(
          profile,
          weakCategories: weak,
          recentQuizHistory: history,
          achievements: badges,
          leaderboardRank: rk,
          leaderboardTotalPlayers: total,
        );
        unawaited(
          ref.read(authNotifierProvider.notifier).applyServerUserStats(
                totalScore: profile.totalScore,
                streak: profile.streak,
              ),
        );
        _applyProfileToAuthCache(profile);
        if (silent) {
          unawaited(ref.read(homeNotifierProvider.notifier).loadCategories(silent: true));
        }
        return true;
      },
    );
  }

  Future<bool> updateDisplayName(String name) async {
    if (state is! ProfileLoaded) {
      return false;
    }
    final ProfileLoaded cur = state as ProfileLoaded;
    final AuthState auth = ref.read(authNotifierProvider);
    if (kAuthDesignBypass || auth is! AuthAuthenticated) {
      final ProfileEntity p = cur.profile;
      final ProfileEntity updated = ProfileEntity(
        name: name.trim(),
        email: p.email,
        avatarUrl: p.avatarUrl,
        targetExam: p.targetExam,
        memberSince: p.memberSince,
        totalScore: p.totalScore,
        streak: p.streak,
        gamesPlayed: p.gamesPlayed,
        gems: p.gems,
        dailyRewardCanClaim: p.dailyRewardCanClaim,
        dailyRewardGems: p.dailyRewardGems,
        livesCurrent: p.livesCurrent,
        livesMax: p.livesMax,
        livesNextRefillAt: p.livesNextRefillAt,
      );
      state = ProfileLoaded(
        updated,
        weakCategories: cur.weakCategories,
        recentQuizHistory: cur.recentQuizHistory,
        achievements: cur.achievements,
        leaderboardRank: cur.leaderboardRank,
        leaderboardTotalPlayers: cur.leaderboardTotalPlayers,
      );
      if (auth is AuthAuthenticated) {
        _applyProfileToAuthCache(updated);
      }
      return true;
    }
    state = ProfileLoaded(
      cur.profile,
      saving: true,
      weakCategories: cur.weakCategories,
      recentQuizHistory: cur.recentQuizHistory,
      achievements: cur.achievements,
      leaderboardRank: cur.leaderboardRank,
      leaderboardTotalPlayers: cur.leaderboardTotalPlayers,
    );
    final result = await _updateProfileNameUseCase(name.trim());
    return result.fold(
      (failure) {
        state = ProfileError(failure.message);
        return false;
      },
      (profile) {
        state = ProfileLoaded(
          profile,
          weakCategories: cur.weakCategories,
          recentQuizHistory: cur.recentQuizHistory,
          achievements: cur.achievements,
          leaderboardRank: cur.leaderboardRank,
          leaderboardTotalPlayers: cur.leaderboardTotalPlayers,
        );
        _applyProfileToAuthCache(profile);
        return true;
      },
    );
  }

  Future<bool> saveProfileDetails({
    required String fullName,
    required String studyGoalSlug,
  }) async {
    if (state is! ProfileLoaded) {
      return false;
    }
    final ProfileLoaded cur = state as ProfileLoaded;
    if (ref.read(authNotifierProvider) is! AuthAuthenticated || kAuthDesignBypass) {
      return false;
    }
    final String goal = studyGoalSlug.trim().toLowerCase();
    final String trimmedName = fullName.trim();
    if (trimmedName.length < 2) {
      return false;
    }

    final bool examChanged = goal != cur.profile.targetExam.trim().toLowerCase();

    state = ProfileLoaded(
      cur.profile,
      saving: true,
      weakCategories: cur.weakCategories,
      recentQuizHistory: cur.recentQuizHistory,
      achievements: cur.achievements,
      leaderboardRank: cur.leaderboardRank,
      leaderboardTotalPlayers: cur.leaderboardTotalPlayers,
    );

    final result = await _updateProfileFieldsUseCase(name: trimmedName, studyGoalSlug: goal);

    return await result.fold(
      (failure) async {
        state = ProfileLoaded(
          cur.profile,
          saving: false,
          weakCategories: cur.weakCategories,
          recentQuizHistory: cur.recentQuizHistory,
          achievements: cur.achievements,
          leaderboardRank: cur.leaderboardRank,
          leaderboardTotalPlayers: cur.leaderboardTotalPlayers,
        );
        return false;
      },
      (ProfileEntity profile) async {
        _applyProfileToAuthCache(profile);
        if (examChanged) {
          await ref.read(homeNotifierProvider.notifier).loadCategories(silent: true);
        }
        await load();
        return true;
      },
    );
  }

  Future<bool> uploadAvatarBytes(List<int> bytes, {required String filename}) async {
    if (state is! ProfileLoaded) {
      return false;
    }
    final ProfileLoaded cur = state as ProfileLoaded;
    if (ref.read(authNotifierProvider) is! AuthAuthenticated || kAuthDesignBypass) {
      return false;
    }

    state = ProfileLoaded(
      cur.profile,
      saving: true,
      weakCategories: cur.weakCategories,
      recentQuizHistory: cur.recentQuizHistory,
      achievements: cur.achievements,
      leaderboardRank: cur.leaderboardRank,
      leaderboardTotalPlayers: cur.leaderboardTotalPlayers,
    );

    final result = await _uploadProfileAvatarUseCase(bytes, filename: filename);

    return result.fold(
      (failure) {
        state = ProfileLoaded(
          cur.profile,
          saving: false,
          weakCategories: cur.weakCategories,
          recentQuizHistory: cur.recentQuizHistory,
          achievements: cur.achievements,
          leaderboardRank: cur.leaderboardRank,
          leaderboardTotalPlayers: cur.leaderboardTotalPlayers,
        );
        return false;
      },
      (ProfileEntity profile) {
        state = ProfileLoaded(
          profile,
          saving: false,
          weakCategories: cur.weakCategories,
          recentQuizHistory: cur.recentQuizHistory,
          achievements: cur.achievements,
          leaderboardRank: cur.leaderboardRank,
          leaderboardTotalPlayers: cur.leaderboardTotalPlayers,
        );
        _applyProfileToAuthCache(profile);
        return true;
      },
    );
  }

  /// After rewarded ad completion. Returns gems granted, or `null` on failure/limit.
  Future<int?> claimRewardedAdBonus() async {
    if (ref.read(authNotifierProvider) is! AuthAuthenticated || kAuthDesignBypass) {
      return null;
    }
    final result = await ref.read(profileRepositoryProvider).claimRewardedAdBonus();
    return result.fold(
      (_) => null,
      (int gems) async {
        await load(silent: true);
        return gems;
      },
    );
  }

  Future<bool> claimRewardedAdLife() async {
    if (ref.read(authNotifierProvider) is! AuthAuthenticated || kAuthDesignBypass) {
      return false;
    }
    final result = await ref.read(profileRepositoryProvider).claimRewardedAdLife();
    return result.fold(
      (_) => false,
      (ProfileEntity profile) async {
        if (state is ProfileLoaded) {
          final cur = state as ProfileLoaded;
          state = ProfileLoaded(
            profile,
            weakCategories: cur.weakCategories,
            recentQuizHistory: cur.recentQuizHistory,
            achievements: cur.achievements,
            leaderboardRank: cur.leaderboardRank,
            leaderboardTotalPlayers: cur.leaderboardTotalPlayers,
          );
        } else {
          await load(silent: true);
        }
        return true;
      },
    );
  }

  /// Returns `null` on success, or an error message to show the user.
  Future<String?> purchaseShopItem(String itemId) async {
    if (ref.read(authNotifierProvider) is! AuthAuthenticated || kAuthDesignBypass) {
      return 'Sign in to purchase';
    }
    if (state is! ProfileLoaded) {
      return 'Profile not loaded';
    }
    final ProfileLoaded cur = state as ProfileLoaded;
    final result = await ref.read(profileRepositoryProvider).purchaseShopItem(itemId);
    return result.fold(
      (Failure failure) => failure.message,
      (ProfileEntity profile) {
        state = ProfileLoaded(
          profile,
          weakCategories: cur.weakCategories,
          recentQuizHistory: cur.recentQuizHistory,
          achievements: cur.achievements,
          leaderboardRank: cur.leaderboardRank,
          leaderboardTotalPlayers: cur.leaderboardTotalPlayers,
        );
        unawaited(
          ref.read(homeNotifierProvider.notifier).loadCategories(silent: true),
        );
        return null;
      },
    );
  }

  void applyInventory(ProfileInventory inventory) {
    if (state is! ProfileLoaded) {
      return;
    }
    final ProfileLoaded cur = state as ProfileLoaded;
    final ProfileEntity p = cur.profile;
    state = ProfileLoaded(
      ProfileEntity(
        name: p.name,
        email: p.email,
        avatarUrl: p.avatarUrl,
        targetExam: p.targetExam,
        memberSince: p.memberSince,
        totalScore: p.totalScore,
        streak: p.streak,
        gamesPlayed: p.gamesPlayed,
        gems: p.gems,
        dailyRewardCanClaim: p.dailyRewardCanClaim,
        dailyRewardGems: p.dailyRewardGems,
        livesCurrent: p.livesCurrent,
        livesMax: p.livesMax,
        livesNextRefillAt: p.livesNextRefillAt,
        inventory: inventory,
      ),
      weakCategories: cur.weakCategories,
      recentQuizHistory: cur.recentQuizHistory,
      achievements: cur.achievements,
      leaderboardRank: cur.leaderboardRank,
      leaderboardTotalPlayers: cur.leaderboardTotalPlayers,
    );
  }
}
