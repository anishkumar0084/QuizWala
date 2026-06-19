import 'package:dio/dio.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/error/exceptions.dart';
import 'package:nebula_quiz_ai/core/network/api_client.dart';
import 'package:nebula_quiz_ai/features/search/domain/entities/public_user_profile.dart';
import 'package:nebula_quiz_ai/features/search/domain/entities/search_entities.dart';

abstract class SearchRemoteDataSource {
  Future<SearchResults> fetchSearch({required String query, int limit = 20});

  Future<PublicUserProfile> fetchPublicProfile(String userId);
}

class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  SearchRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<SearchResults> fetchSearch({required String query, int limit = 20}) async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(
        ApiConstants.search,
        queryParameters: <String, dynamic>{
          'q': query.trim(),
          'limit': limit,
        },
      );
      final Object? data = res.data;
      if (data is Map<String, dynamic>) {
        return SearchResults.fromJson(data);
      }
      throw ServerException('Invalid search response');
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Search failed', e.response?.statusCode?.toString());
    }
  }

  @override
  Future<PublicUserProfile> fetchPublicProfile(String userId) async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(
        ApiConstants.searchPlayer(userId),
      );
      final Object? data = res.data;
      if (data is Map<String, dynamic>) {
        return PublicUserProfile.fromJson(data);
      }
      throw ServerException('Invalid profile response');
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data is Map ? (e.response!.data['message'] as String?) ?? 'Player not found' : 'Player not found',
        e.response?.statusCode?.toString(),
      );
    }
  }
}
