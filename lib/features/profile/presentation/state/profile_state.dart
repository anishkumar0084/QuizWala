import 'package:equatable/equatable.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_achievement_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/category_stat_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/quiz_history_item.dart';

sealed class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => <Object?>[];
}

final class ProfileInitial extends ProfileState {
  const ProfileInitial();
}

final class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

final class ProfileLoaded extends ProfileState {
  const ProfileLoaded(
    this.profile, {
    this.saving = false,
    this.weakCategories = const <CategoryStatEntity>[],
    this.recentQuizHistory = const <QuizHistoryItem>[],
    this.achievements = const <ProfileAchievement>[],
    this.leaderboardRank,
    this.leaderboardTotalPlayers,
  });

  final ProfileEntity profile;
  final bool saving;

  /// Up to 3 categories (weakest accuracy first), from `/quiz/category-stats`.
  final List<CategoryStatEntity> weakCategories;

  /// Latest sessions from `GET /quiz/history` (non–practice).
  final List<QuizHistoryItem> recentQuizHistory;

  /// From `GET /profile/me/achievements`.
  final List<ProfileAchievement> achievements;

  /// `GET /leaderboard/my-rank` within [profile.targetExam] cohort (`null` = not ranked yet).
  final int? leaderboardRank;
  final int? leaderboardTotalPlayers;

  @override
  List<Object?> get props => <Object?>[
        profile,
        saving,
        weakCategories,
        recentQuizHistory,
        achievements,
        leaderboardRank,
        leaderboardTotalPlayers,
      ];
}

final class ProfileError extends ProfileState {
  const ProfileError(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
