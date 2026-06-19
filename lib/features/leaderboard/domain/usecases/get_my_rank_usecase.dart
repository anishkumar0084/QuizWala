import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_my_rank_entity.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/repositories/leaderboard_repository.dart';

class GetMyRankUseCase {
  GetMyRankUseCase(this._repository);

  final LeaderboardRepository _repository;

  Future<Either<Failure, LeaderboardMyRankEntity>> call({String? studyGoalSlug}) =>
      _repository.getMyRank(studyGoalSlug: studyGoalSlug);
}
