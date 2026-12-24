import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_achievement_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_inventory.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ProfileEntity>> getProfile();
  Future<Either<Failure, List<ProfileAchievement>>> getAchievements();

  Future<Either<Failure, ProfileEntity>> updateDisplayName(String name);

  Future<Either<Failure, ProfileEntity>> updateProfileFields({String? name, String? studyGoalSlug});

  Future<Either<Failure, ProfileEntity>> uploadAvatar(List<int> fileBytes, {required String filename});

  Future<Either<Failure, ProfileEntity>> claimDailyReward();

  Future<Either<Failure, int>> claimRewardedAdBonus();

  Future<Either<Failure, ProfileEntity>> claimRewardedAdLife();

  Future<Either<Failure, ProfileEntity>> purchaseShopItem(String itemId);

  Future<Either<Failure, ProfileInventory>> consumePowerUp(String itemId);

  Future<Either<Failure, Map<String, dynamic>>> fetchMonetizationNudge();

  Future<Either<Failure, void>> trackMonetizationAction(String action);
}
