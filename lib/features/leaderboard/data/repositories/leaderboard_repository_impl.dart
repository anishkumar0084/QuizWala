import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/exceptions.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/leaderboard/data/datasources/leaderboard_remote_datasource.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_entity.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_my_rank_entity.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/repositories/leaderboard_repository.dart';

class LeaderboardRepositoryImpl implements LeaderboardRepository {
  LeaderboardRepositoryImpl(this._remote);

  final LeaderboardRemoteDataSource _remote;

  @override
  Future<Either<Failure, List<LeaderboardEntryEntity>>> getLeaderboard({String? studyGoalSlug}) async {
    try {
      final list = await _remote.fetchLeaderboard(studyGoalSlug: studyGoalSlug);
      return Right<Failure, List<LeaderboardEntryEntity>>(list);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, LeaderboardMyRankEntity>> getMyRank({String? studyGoalSlug}) async {
    try {
      final LeaderboardMyRankEntity r = await _remote.fetchMyRank(studyGoalSlug: studyGoalSlug);
      return Right<Failure, LeaderboardMyRankEntity>(r);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
