import 'package:dio/dio.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/error/exceptions.dart';
import 'package:nebula_quiz_ai/core/network/api_client.dart';
import 'package:nebula_quiz_ai/features/quests/data/quests_models.dart';

abstract class QuestsRemoteDataSource {
  Future<QuestsOverview> fetchOverview();
  Future<void> claimReward(String questId);
}

class QuestsRemoteDataSourceImpl implements QuestsRemoteDataSource {
  QuestsRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<QuestsOverview> fetchOverview() async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(ApiConstants.quests);
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid quests response');
      }
      return QuestsOverview.fromJson(data);
    } on DioException catch (e) {
      throw ServerException(_message(e, 'Failed to load quests'));
    }
  }

  @override
  Future<void> claimReward(String questId) async {
    try {
      await _apiClient.post<dynamic>(
        ApiConstants.questClaim(questId),
        data: <String, dynamic>{},
      );
    } on DioException catch (e) {
      throw ServerException(_message(e, 'Could not claim reward'));
    }
  }

  static String _message(DioException e, String fallback) {
    final Object? data = e.response?.data;
    if (data is Map<String, dynamic>) {
      final Object? m = data['message'];
      if (m is String && m.isNotEmpty) {
        return m;
      }
    }
    return e.message ?? fallback;
  }
}
