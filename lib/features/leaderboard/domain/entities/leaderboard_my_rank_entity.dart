import 'package:equatable/equatable.dart';

/// `GET /leaderboard/my-rank` (goal-scoped; `ranked` false until user has a leaderboard row).
class LeaderboardMyRankEntity extends Equatable {
  const LeaderboardMyRankEntity({
    required this.ranked,
    required this.goal,
    required this.totalPlayers,
    this.rank,
  });

  final bool ranked;

  /// Rank within the goal cohort (1-based) when [ranked].
  final int? rank;
  final int totalPlayers;
  final String goal;

  @override
  List<Object?> get props => <Object?>[ranked, rank, totalPlayers, goal];
}
