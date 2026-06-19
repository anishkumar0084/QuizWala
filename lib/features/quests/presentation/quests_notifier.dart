import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/quests/data/datasources/quests_remote_datasource.dart';
import 'package:nebula_quiz_ai/features/quests/data/quests_models.dart';

final questsRemoteDataSourceProvider = Provider<QuestsRemoteDataSource>((Ref ref) {
  return QuestsRemoteDataSourceImpl(ref.watch(apiClientProvider));
});

/// Refetch with [ref.invalidate(questsOverviewProvider)] or pull-to-refresh.
final questsOverviewProvider = FutureProvider.autoDispose<QuestsOverview>((Ref ref) {
  final QuestsRemoteDataSource ds = ref.watch(questsRemoteDataSourceProvider);
  return ds.fetchOverview();
});
