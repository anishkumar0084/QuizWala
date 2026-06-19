import 'package:equatable/equatable.dart';

class LeaderboardEntryEntity extends Equatable {
  const LeaderboardEntryEntity({
    required this.rank,
    required this.name,
    required this.score,
    this.isCurrentUser = false,
  });

  final int rank;
  final String name;
  final int score;
  final bool isCurrentUser;

  @override
  List<Object?> get props => <Object?>[rank, name, score, isCurrentUser];
}
