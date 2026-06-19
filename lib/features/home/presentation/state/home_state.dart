import 'package:equatable/equatable.dart';
import 'package:nebula_quiz_ai/features/home/domain/entities/category_entity.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_achievement_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/category_stat_entity.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => <Object?>[];
}

final class HomeInitial extends HomeState {
  const HomeInitial();
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeLoaded extends HomeState {
  const HomeLoaded({
    required this.categories,
    this.practiceFocus = const <CategoryStatEntity>[],
    this.mistakeCount = 0,
    this.gems = 0,
    this.dailyRewardCanClaim = false,
    this.dailyRewardGems = 5,
    this.leaderboardTop = const <LeaderboardEntryEntity>[],
    this.leaderboardSuppressYouRow = false,
    this.achievementsPreview = const <ProfileAchievement>[],
    this.dailyChallengeAlreadyDone,
    this.livesCurrent = 0,
    this.livesMax = 5,
    this.livesNextRefillAt,
    this.heartsSyncedFromServer = false,
  });

  final List<CategoryEntity> categories;

  /// Weakest categories (max 3) when logged in; same source as profile.
  final List<CategoryStatEntity> practiceFocus;

  /// Wrong-answer pool size (logged-in only); drives “Fix mistakes” CTA.
  final int mistakeCount;

  /// From GET /profile/me when logged in.
  final int gems;
  final bool dailyRewardCanClaim;
  final int dailyRewardGems;

  /// Up to three other players (current user excluded) for study goal cohort.
  final List<LeaderboardEntryEntity> leaderboardTop;

  /// When [leaderboardTop] includes `isCurrentUser`, hide the extra YOU row.
  final bool leaderboardSuppressYouRow;

  /// Achievements for the home strip (logged-in; may be empty).
  final List<ProfileAchievement> achievementsPreview;

  /// `null` when guest, design bypass, or status request failed.
  final bool? dailyChallengeAlreadyDone;

  /// Hearts from `GET /profile/me` (`lives`).
  final int livesCurrent;
  final int livesMax;
  final DateTime? livesNextRefillAt;

  /// When false, home shows honest placeholder copy (guest or design bypass / no profile).
  final bool heartsSyncedFromServer;

  @override
  List<Object?> get props => <Object?>[
        categories,
        practiceFocus,
        mistakeCount,
        gems,
        dailyRewardCanClaim,
        dailyRewardGems,
        leaderboardTop,
        leaderboardSuppressYouRow,
        achievementsPreview,
        dailyChallengeAlreadyDone,
        livesCurrent,
        livesMax,
        livesNextRefillAt,
        heartsSyncedFromServer,
      ];
}

final class HomeError extends HomeState {
  const HomeError(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
