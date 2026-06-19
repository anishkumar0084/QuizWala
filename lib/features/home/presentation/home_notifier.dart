import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/auth/auth_design_bypass.dart';
import 'package:nebula_quiz_ai/features/auth/domain/entities/user_entity.dart';
import 'package:nebula_quiz_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:nebula_quiz_ai/features/home/domain/entities/category_entity.dart';
import 'package:nebula_quiz_ai/features/home/domain/usecases/get_categories_usecase.dart';
import 'package:nebula_quiz_ai/features/home/presentation/state/home_state.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_entity.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/usecases/get_leaderboard_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_achievement_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/usecases/get_achievements_usecase.dart';
import 'package:nebula_quiz_ai/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/category_stat_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/repositories/quiz_repository.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/usecases/get_category_stats_usecase.dart';

part 'home_notifier.g.dart';

@Riverpod(keepAlive: false, name: 'homeNotifierProvider')
class HomeNotifier extends _$HomeNotifier {
  bool _loadInFlight = false;

  GetCategoriesUseCase get _getCategoriesUseCase => ref.read(getCategoriesUseCaseProvider);
  AuthRepository get _authRepository => ref.read(authRepositoryProvider);
  GetCategoryStatsUseCase get _getCategoryStatsUseCase => ref.read(getCategoryStatsUseCaseProvider);
  QuizRepository get _quizRepository => ref.read(quizRepositoryProvider);
  GetProfileUseCase get _getProfileUseCase => ref.read(getProfileUseCaseProvider);
  GetLeaderboardUseCase get _getLeaderboardUseCase => ref.read(getLeaderboardUseCaseProvider);
  GetAchievementsUseCase get _getAchievementsUseCase => ref.read(getAchievementsUseCaseProvider);

  List<LeaderboardEntryEntity> _leaderboardTopThree(List<LeaderboardEntryEntity> rows) {
    final List<LeaderboardEntryEntity> out = <LeaderboardEntryEntity>[];
    for (final LeaderboardEntryEntity e in rows) {
      if (out.length >= 3) {
        break;
      }
      if (e.isCurrentUser) {
        continue;
      }
      out.add(e);
    }
    return out;
  }

  List<ProfileAchievement> _achievementStripOrder(List<ProfileAchievement> raw) {
    final List<ProfileAchievement> copy = List<ProfileAchievement>.from(raw);
    copy.sort((ProfileAchievement a, ProfileAchievement b) {
      if (a.unlocked != b.unlocked) {
        return b.unlocked ? 1 : -1;
      }
      return a.title.compareTo(b.title);
    });
    return copy.take(8).toList();
  }

  @override
  HomeState build() {
    Future<void>.microtask(loadCategories);
    return const HomeInitial();
  }

  /// [silent] avoids [HomeLoading] shimmer (e.g. after daily reward claim when UI already patched).
  Future<void> loadCategories({bool silent = false}) async {
    if (_loadInFlight) {
      return;
    }
    _loadInFlight = true;
    try {
      if (!silent) {
        state = const HomeLoading();
      }
    final userResult = await _authRepository.currentUser();
    final UserEntity? authedUser = userResult.fold((_) => null, (UserEntity? u) => u);
    final bool loggedIn = authedUser != null;
    final String g = (authedUser?.targetExam ?? 'general').trim();
    final String studyGoalSlug = g.isEmpty ? 'general' : g;

    final Future<ProfileEntity?> profileFuture = loggedIn && !kAuthDesignBypass
        ? _getProfileUseCase().then(
            (either) => either.fold((_) => null, (ProfileEntity p) => p),
          )
        : Future<ProfileEntity?>.value(null);

    final result = await _getCategoriesUseCase();
    final List<CategoryEntity>? categories = result.fold(
      (failure) {
        if (!silent) {
          state = HomeError(failure.message);
        }
        return null;
      },
      (List<CategoryEntity> c) => c,
    );
    if (categories == null) {
      return;
    }

    List<CategoryStatEntity> practiceFocus = <CategoryStatEntity>[];
    int mistakeCount = 0;
    List<LeaderboardEntryEntity> leaderboardTop = <LeaderboardEntryEntity>[];
    bool leaderboardSuppressYouRow = false;
    List<ProfileAchievement> achievementsPreview = <ProfileAchievement>[];
    bool? dailyChallengeAlreadyDone;
    if (loggedIn) {
      final statsRes = await _getCategoryStatsUseCase();
      practiceFocus = statsRes.fold(
        (_) => <CategoryStatEntity>[],
        (List<CategoryStatEntity> list) => list.take(3).toList(),
      );
      final mc = await _quizRepository.getMistakesCount();
      mistakeCount = mc.fold((_) => 0, (int n) => n);

      if (!kAuthDesignBypass) {
        final lbFuture = _getLeaderboardUseCase(studyGoalSlug: studyGoalSlug);
        final achFuture = _getAchievementsUseCase();
        final dailyFuture = _quizRepository.getDailyChallengeCompletedToday();
        final lbRes = await lbFuture;
        leaderboardTop = lbRes.fold(
          (_) => <LeaderboardEntryEntity>[],
          (List<LeaderboardEntryEntity> list) {
            List<LeaderboardEntryEntity> preview = _leaderboardTopThree(list);
            if (preview.isEmpty && list.isNotEmpty) {
              preview = list.take(3).toList();
            }
            leaderboardSuppressYouRow =
                preview.isNotEmpty && preview.any((LeaderboardEntryEntity e) => e.isCurrentUser);
            return preview;
          },
        );
        final achRes = await achFuture;
        achievementsPreview = achRes.fold(
          (_) => <ProfileAchievement>[],
          (List<ProfileAchievement> list) => _achievementStripOrder(list),
        );
        final dailyRes = await dailyFuture;
        dailyChallengeAlreadyDone = dailyRes.fold((_) => null, (bool done) => done);
      }
    }

    final ProfileEntity? freshProfile = await profileFuture;
    int gems = 0;
    bool dailyRewardCanClaim = false;
    int dailyRewardGems = 5;
    int livesCurrent = 0;
    int livesMax = 5;
    DateTime? livesNextRefillAt;
    bool heartsSyncedFromServer = false;
    if (freshProfile != null) {
      gems = freshProfile.gems;
      dailyRewardCanClaim = freshProfile.dailyRewardCanClaim;
      dailyRewardGems = freshProfile.dailyRewardGems;
      livesCurrent = freshProfile.livesCurrent;
      livesMax = freshProfile.livesMax.clamp(1, 99);
      livesNextRefillAt = freshProfile.livesNextRefillAt;
      heartsSyncedFromServer = true;
      await ref.read(authNotifierProvider.notifier).applyServerUserStats(
            totalScore: freshProfile.totalScore,
            streak: freshProfile.streak,
          );
    }

    state = HomeLoaded(
      categories: categories,
      practiceFocus: practiceFocus,
      mistakeCount: mistakeCount,
      gems: gems,
      dailyRewardCanClaim: dailyRewardCanClaim,
      dailyRewardGems: dailyRewardGems,
      leaderboardTop: leaderboardTop,
      leaderboardSuppressYouRow: leaderboardSuppressYouRow,
      achievementsPreview: achievementsPreview,
      dailyChallengeAlreadyDone: dailyChallengeAlreadyDone,
      livesCurrent: livesCurrent,
      livesMax: livesMax,
      livesNextRefillAt: livesNextRefillAt,
      heartsSyncedFromServer: heartsSyncedFromServer,
    );
    } finally {
      _loadInFlight = false;
    }
  }

  /// Updates gems / daily-reward flags immediately from claim or GET profile response.
  void applyProfileSnapshotForInstantUi(ProfileEntity profile) {
    final HomeState s = state;
    if (s is! HomeLoaded) {
      return;
    }
    state = HomeLoaded(
      categories: s.categories,
      practiceFocus: s.practiceFocus,
      mistakeCount: s.mistakeCount,
      gems: profile.gems,
      dailyRewardCanClaim: profile.dailyRewardCanClaim,
      dailyRewardGems: profile.dailyRewardGems,
      leaderboardTop: s.leaderboardTop,
      leaderboardSuppressYouRow: s.leaderboardSuppressYouRow,
      achievementsPreview: s.achievementsPreview,
      dailyChallengeAlreadyDone: s.dailyChallengeAlreadyDone,
      livesCurrent: profile.livesCurrent,
      livesMax: profile.livesMax,
      livesNextRefillAt: profile.livesNextRefillAt,
      heartsSyncedFromServer: true,
    );
  }
}
