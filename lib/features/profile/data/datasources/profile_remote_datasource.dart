import 'package:dio/dio.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/error/exceptions.dart';
import 'package:nebula_quiz_ai/core/network/api_client.dart';
import 'package:nebula_quiz_ai/core/network/dio_error_util.dart';
import 'package:nebula_quiz_ai/features/profile/data/models/profile_model.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_achievement_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_inventory.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> fetchProfile();
  Future<List<ProfileAchievement>> fetchAchievements();

  Future<ProfileModel> updateDisplayName(String name);

  Future<ProfileModel> updateProfile({String? name, String? studyGoalSlug});

  /// Multipart field `photo` → Cloudinary URL on server.
  Future<ProfileModel> uploadAvatarPhoto(List<int> fileBytes, {required String filename});

  /// POST claim; throws [ServerException] with 409 when already claimed today.
  Future<ProfileModel> claimDailyReward();

  /// Returns gems granted this claim.
  Future<int> claimRewardedAdBonus();

  Future<ProfileModel> claimRewardedAdLife();

  Future<ProfileModel> purchaseShopItem(String itemId);

  Future<ProfileInventory> consumePowerUp(String itemId);

  Future<Map<String, dynamic>> fetchMonetizationNudge();

  Future<void> trackMonetizationAction(String action);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  ProfileRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<List<ProfileAchievement>> fetchAchievements() async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(ApiConstants.profileAchievements);
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid achievements');
      }
      final List<dynamic>? raw = data['achievements'] as List<dynamic>?;
      if (raw == null) {
        return <ProfileAchievement>[];
      }
      return raw
          .map((dynamic e) => ProfileAchievement.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(
        DioErrorUtil.messageFrom(e, 'Achievements failed'),
        DioErrorUtil.codeFromBody(e),
      );
    }
  }

  @override
  Future<ProfileModel> fetchProfile() async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(ApiConstants.profile);
      final data = res.data;
      if (data is Map<String, dynamic>) {
        return ProfileModel.fromJson(data);
      }
      throw ServerException('Invalid profile');
    } on DioException catch (e) {
      if (_isOffline(e)) {
        return const ProfileModel(
          name: 'QuizWala Player',
          email: 'player@quizwala.in',
          targetExam: 'general',
          totalScore: 1200,
          streak: 5,
          gamesPlayed: 42,
          gems: 0,
          dailyRewardCanClaim: false,
          dailyRewardGems: 5,
        );
      }
      throw ServerException(
        DioErrorUtil.messageFrom(e, 'Profile failed'),
        DioErrorUtil.codeFromBody(e),
      );
    }
  }

  bool _isOffline(DioException e) {
    return e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout;
  }

  @override
  Future<int> claimRewardedAdBonus() async {
    try {
      final Response<dynamic> res = await _apiClient.post<dynamic>(ApiConstants.profileRewardedAdBonus);
      final Object? data = res.data;
      if (data is Map<String, dynamic>) {
        return (data['gemsGranted'] as num?)?.toInt() ?? 0;
      }
      throw ServerException('Invalid rewarded ad response');
    } on DioException catch (e) {
      throw ServerException(
        _extractMessage(e) ?? 'Rewarded ad bonus failed',
        e.response?.statusCode?.toString(),
      );
    }
  }

  @override
  Future<ProfileModel> claimRewardedAdLife() async {
    try {
      final Response<dynamic> res = await _apiClient.post<dynamic>('/profile/me/rewarded-ad-life');
      final Object? data = res.data;
      if (data is Map<String, dynamic>) {
        return ProfileModel.fromJson(data);
      }
      throw ServerException('Invalid rewarded ad life response');
    } on DioException catch (e) {
      throw ServerException(
        _extractMessage(e) ?? 'Rewarded ad life failed',
        e.response?.statusCode?.toString(),
      );
    }
  }

  @override
  Future<ProfileModel> claimDailyReward() async {
    try {
      final Response<dynamic> res = await _apiClient.post<dynamic>(ApiConstants.profileDailyRewardClaim);
      final Object? data = res.data;
      if (data is Map<String, dynamic>) {
        final Map<String, dynamic> copy = Map<String, dynamic>.from(data);
        copy.remove('gemsGranted');
        return ProfileModel.fromJson(copy);
      }
      throw ServerException('Invalid daily reward response');
    } on DioException catch (e) {
      throw ServerException(
        _extractMessage(e) ?? 'Daily reward failed',
        e.response?.statusCode?.toString(),
      );
    }
  }

  String? _extractMessage(DioException e) {
    return DioErrorUtil.messageFromBody(e);
  }

  @override
  Future<ProfileModel> updateProfile({String? name, String? studyGoalSlug}) async {
    try {
      final Map<String, dynamic> body = <String, dynamic>{};
      if (name != null && name.trim().isNotEmpty) {
        body['name'] = name.trim();
      }
      final String? g = studyGoalSlug?.trim();
      if (g != null && g.isNotEmpty) {
        body['targetExam'] = g;
      }
      if (body.isEmpty) {
        throw ServerException('Nothing to update');
      }
      final Response<dynamic> res = await _apiClient.patch<dynamic>(ApiConstants.profile, data: body);
      final Object? data = res.data;
      if (data is Map<String, dynamic>) {
        return ProfileModel.fromJson(data);
      }
      throw ServerException('Invalid profile response');
    } on DioException catch (e) {
      throw ServerException(_extractMessage(e) ?? 'Profile update failed', e.response?.statusCode?.toString());
    }
  }

  @override
  Future<ProfileModel> uploadAvatarPhoto(List<int> fileBytes, {required String filename}) async {
    try {
      final FormData form = FormData.fromMap(<String, dynamic>{
        'photo': MultipartFile.fromBytes(fileBytes, filename: filename),
      });
      final Response<dynamic> res = await _apiClient.post<dynamic>(
        ApiConstants.profileAvatar,
        data: form,
      );
      final Object? data = res.data;
      if (data is Map<String, dynamic>) {
        return ProfileModel.fromJson(data);
      }
      throw ServerException('Invalid avatar response');
    } on DioException catch (e) {
      throw ServerException(_extractMessage(e) ?? 'Avatar upload failed', e.response?.statusCode?.toString());
    }
  }

  @override
  Future<ProfileModel> updateDisplayName(String name) async {
    try {
      final Response<dynamic> res = await _apiClient.patch<dynamic>(
        ApiConstants.profile,
        data: <String, dynamic>{'name': name.trim()},
      );
      final data = res.data;
      if (data is Map<String, dynamic>) {
        return ProfileModel.fromJson(data);
      }
      throw ServerException('Invalid profile response');
    } on DioException catch (e) {
      throw ServerException(
        DioErrorUtil.messageFrom(e, 'Could not update name'),
        DioErrorUtil.codeFromBody(e),
      );
    }
  }

  @override
  Future<ProfileModel> purchaseShopItem(String itemId) async {
    try {
      final Response<dynamic> res = await _apiClient.post<dynamic>(
        ApiConstants.profileShopPurchase,
        data: <String, dynamic>{'itemId': itemId},
      );
      final Object? data = res.data;
      if (data is Map<String, dynamic>) {
        return ProfileModel.fromJson(data);
      }
      throw ServerException('Invalid shop purchase response');
    } on DioException catch (e) {
      throw ServerException(
        _extractMessage(e) ?? 'Purchase failed',
        e.response?.statusCode?.toString(),
      );
    }
  }

  @override
  Future<ProfileInventory> consumePowerUp(String itemId) async {
    try {
      final Response<dynamic> res = await _apiClient.post<dynamic>(
        ApiConstants.profileShopConsume,
        data: <String, dynamic>{'itemId': itemId},
      );
      final Object? data = res.data;
      if (data is Map<String, dynamic>) {
        return ProfileInventory.fromJson(data['inventory']);
      }
      throw ServerException('Invalid consume response');
    } on DioException catch (e) {
      throw ServerException(
        _extractMessage(e) ?? 'Could not use power-up',
        e.response?.statusCode?.toString(),
      );
    }
  }

  @override
  Future<Map<String, dynamic>> fetchMonetizationNudge() async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(ApiConstants.monetizationNudge);
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid nudge response');
      }
      return data;
    } on DioException catch (e) {
      throw ServerException(
        _extractMessage(e) ?? 'Monetization nudge failed',
        e.response?.statusCode?.toString(),
      );
    }
  }

  @override
  Future<void> trackMonetizationAction(String action) async {
    try {
      await _apiClient.post<dynamic>(
        ApiConstants.monetizationTrack,
        data: <String, dynamic>{'action': action},
      );
    } on DioException catch (e) {
      throw ServerException(
        _extractMessage(e) ?? 'Monetization tracking failed',
        e.response?.statusCode?.toString(),
      );
    }
  }
}
