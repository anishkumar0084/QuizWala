import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/exceptions.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_achievement_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_inventory.dart';
import 'package:nebula_quiz_ai/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._remote);

  final ProfileRemoteDataSource _remote;

  @override
  Future<Either<Failure, ProfileEntity>> getProfile() async {
    try {
      final profile = await _remote.fetchProfile();
      return Right<Failure, ProfileEntity>(profile);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProfileAchievement>>> getAchievements() async {
    try {
      final List<ProfileAchievement> list = await _remote.fetchAchievements();
      return Right<Failure, List<ProfileAchievement>>(list);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfileEntity>> claimDailyReward() async {
    try {
      final profile = await _remote.claimDailyReward();
      return Right<Failure, ProfileEntity>(profile);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> claimRewardedAdBonus() async {
    try {
      final int gems = await _remote.claimRewardedAdBonus();
      return Right<Failure, int>(gems);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfileEntity>> updateDisplayName(String name) async {
    try {
      final profile = await _remote.updateDisplayName(name);
      return Right<Failure, ProfileEntity>(profile);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfileEntity>> updateProfileFields({String? name, String? studyGoalSlug}) async {
    try {
      final ProfileEntity profile = await _remote.updateProfile(name: name, studyGoalSlug: studyGoalSlug);
      return Right<Failure, ProfileEntity>(profile);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfileEntity>> uploadAvatar(List<int> fileBytes, {required String filename}) async {
    try {
      final ProfileEntity profile = await _remote.uploadAvatarPhoto(fileBytes, filename: filename);
      return Right<Failure, ProfileEntity>(profile);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfileEntity>> claimRewardedAdLife() async {
    try {
      final ProfileEntity profile = await _remote.claimRewardedAdLife();
      return Right<Failure, ProfileEntity>(profile);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfileEntity>> purchaseShopItem(String itemId) async {
    try {
      final profile = await _remote.purchaseShopItem(itemId);
      return Right<Failure, ProfileEntity>(profile);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfileInventory>> consumePowerUp(String itemId) async {
    try {
      final ProfileInventory inventory = await _remote.consumePowerUp(itemId);
      return Right<Failure, ProfileInventory>(inventory);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> fetchMonetizationNudge() async {
    try {
      final Map<String, dynamic> nudge = await _remote.fetchMonetizationNudge();
      return Right<Failure, Map<String, dynamic>>(nudge);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> trackMonetizationAction(String action) async {
    try {
      await _remote.trackMonetizationAction(action);
      return const Right<Failure, void>(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
