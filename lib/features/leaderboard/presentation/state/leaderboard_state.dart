import 'package:equatable/equatable.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_entity.dart';

sealed class LeaderboardState extends Equatable {
  const LeaderboardState();

  @override
  List<Object?> get props => <Object?>[];
}

final class LeaderboardInitial extends LeaderboardState {
  const LeaderboardInitial();
}

final class LeaderboardLoading extends LeaderboardState {
  const LeaderboardLoading();
}

final class LeaderboardLoaded extends LeaderboardState {
  const LeaderboardLoaded(this.entries);

  final List<LeaderboardEntryEntity> entries;

  @override
  List<Object?> get props => <Object?>[entries];
}

final class LeaderboardError extends LeaderboardState {
  const LeaderboardError(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
