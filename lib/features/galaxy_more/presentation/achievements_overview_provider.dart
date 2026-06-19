import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_achievement_entity.dart';

final achievementsOverviewProvider =
    FutureProvider.autoDispose<List<ProfileAchievement>>((Ref ref) async {
  final result = await ref.read(getAchievementsUseCaseProvider)();
  return result.fold((_) => throw Exception('achievements'), (list) => list);
});
