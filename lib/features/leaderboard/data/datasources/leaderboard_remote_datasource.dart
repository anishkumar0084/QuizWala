import 'package:dio/dio.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/error/exceptions.dart';
import 'package:nebula_quiz_ai/core/network/api_client.dart';
import 'package:nebula_quiz_ai/core/network/dio_error_util.dart';
import 'package:nebula_quiz_ai/features/leaderboard/data/models/leaderboard_model.dart';
import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_my_rank_entity.dart';

abstract class LeaderboardRemoteDataSource {
  /// [studyGoalSlug] becomes `?goal=` so ranks match battles (same cohort).
  Future<List<LeaderboardEntryModel>> fetchLeaderboard({String? studyGoalSlug});

  Future<LeaderboardMyRankEntity> fetchMyRank({String? studyGoalSlug});
}

class LeaderboardRemoteDataSourceImpl implements LeaderboardRemoteDataSource {
  LeaderboardRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<List<LeaderboardEntryModel>> fetchLeaderboard({String? studyGoalSlug}) async {
    try {
      final String? slug = switch (studyGoalSlug?.trim()) {
        final String s when s.isNotEmpty => s,
        _ => null,
      };
      final Response<dynamic> res = await _apiClient.get<dynamic>(
        ApiConstants.leaderboard,
        queryParameters: slug == null ? null : <String, dynamic>{'goal': slug},
      );
      final data = res.data;
      List<dynamic>? rawList;
      if (data is List<dynamic>) {
        rawList = data;
      } else if (data is Map<String, dynamic>) {
        rawList = data['data'] as List<dynamic>? ?? data['items'] as List<dynamic>?;
      }
      if (rawList == null) {
        throw ServerException('Invalid response format');
      }
      return rawList
          .map((dynamic e) => LeaderboardEntryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(
        DioErrorUtil.messageFrom(e, 'Leaderboard failed'),
        DioErrorUtil.codeFromBody(e),
      );
    }
  }

  @override
  Future<LeaderboardMyRankEntity> fetchMyRank({String? studyGoalSlug}) async {
    try {
      final String? slug = switch (studyGoalSlug?.trim()) {
        final String s when s.isNotEmpty => s,
        _ => null,
      };
      final Response<dynamic> res = await _apiClient.get<dynamic>(
        ApiConstants.leaderboardMyRank,
        queryParameters: slug == null ? null : <String, dynamic>{'goal': slug},
      );
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid my-rank');
      }
      final bool ranked = data['ranked'] == true;
      final int total =
          ((data['totalPlayers'] ?? data['total_players']) as num?)?.toInt() ?? 0;
      final String goal =
          ((data['goal'] as String?) ?? slug ?? 'general').trim().toLowerCase();
      if (!ranked) {
        return LeaderboardMyRankEntity(ranked: false, goal: goal, totalPlayers: total);
      }
      final Object? my = data['myEntry'] ?? data['my_entry'];
      int? rk;
      if (my is Map<String, dynamic>) {
        rk = (my['rank'] as num?)?.toInt();
      }
      return LeaderboardMyRankEntity(
        ranked: true,
        goal: goal,
        totalPlayers: total,
        rank: rk,
      );
    } on DioException catch (e) {
      throw ServerException(
        DioErrorUtil.messageFrom(e, 'My rank failed'),
        DioErrorUtil.codeFromBody(e),
      );
    }
  }
}
