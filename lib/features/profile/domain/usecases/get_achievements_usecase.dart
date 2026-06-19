import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_achievement_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/repositories/profile_repository.dart';

class GetAchievementsUseCase {
  GetAchievementsUseCase(this._repository);

  final ProfileRepository _repository;

  Future<Either<Failure, List<ProfileAchievement>>> call() {
    return _repository.getAchievements();
  }
}
