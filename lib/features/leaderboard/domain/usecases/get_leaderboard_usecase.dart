import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_entity.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/repositories/leaderboard_repository.dart';

class GetLeaderboardUseCase {
  GetLeaderboardUseCase(this._repository);

  final LeaderboardRepository _repository;

  Future<Either<Failure, List<LeaderboardEntryEntity>>> call({String? studyGoalSlug}) =>
      _repository.getLeaderboard(studyGoalSlug: studyGoalSlug);
}
