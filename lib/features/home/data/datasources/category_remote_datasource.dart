import 'package:dio/dio.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/error/exceptions.dart';
import 'package:nebula_quiz_ai/core/network/api_client.dart';
import 'package:nebula_quiz_ai/core/network/dio_error_util.dart';
import 'package:nebula_quiz_ai/features/home/data/models/category_model.dart';

abstract class CategoryRemoteDataSource {
  Future<List<CategoryModel>> fetchCategories({String? goalSlug});
}

class CategoryRemoteDataSourceImpl implements CategoryRemoteDataSource {
  CategoryRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<List<CategoryModel>> fetchCategories({String? goalSlug}) async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(
        ApiConstants.categories,
        queryParameters: goalSlug != null && goalSlug.isNotEmpty
            ? <String, dynamic>{'goal': goalSlug}
            : null,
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
          .map((dynamic e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(
        DioErrorUtil.messageFrom(e, 'Failed to load categories'),
        DioErrorUtil.codeFromBody(e),
      );
    }
  }
}
