import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/search/domain/entities/public_user_profile.dart';
import 'package:nebula_quiz_ai/features/search/domain/entities/search_entities.dart';

final searchResultsProvider = FutureProvider.autoDispose.family<SearchResults, String>((Ref ref, String query) async {
  final ds = ref.watch(searchRemoteDataSourceProvider);
  return ds.fetchSearch(query: query);
});

final publicUserProfileProvider =
    FutureProvider.autoDispose.family<PublicUserProfile, String>((Ref ref, String userId) async {
  final ds = ref.watch(searchRemoteDataSourceProvider);
  return ds.fetchPublicProfile(userId);
});
