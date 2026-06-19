import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_entity.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_my_rank_entity.dart';

abstract class LeaderboardRepository {
  Future<Either<Failure, List<LeaderboardEntryEntity>>> getLeaderboard({String? studyGoalSlug});

  Future<Either<Failure, LeaderboardMyRankEntity>> getMyRank({String? studyGoalSlug});
}
