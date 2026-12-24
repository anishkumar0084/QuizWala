import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/category_stat_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/quiz_history_item.dart';

class StatsOverview {
  const StatsOverview({
    required this.profile,
    required this.history,
    required this.categoryStats,
  });

  final ProfileEntity profile;
  final List<QuizHistoryItem> history;
  final List<CategoryStatEntity> categoryStats;

  int get quizzesPlayed => profile.gamesPlayed;

  int get accuracyPercent {
    if (history.isEmpty) {
      return 0;
    }
    int correct = 0;
    int total = 0;
    for (final QuizHistoryItem h in history) {
      correct += h.correctCount;
      total += h.totalQuestions;
    }
    if (total <= 0) {
      return 0;
    }
    return (correct * 100 / total).round().clamp(0, 100);
  }

  /// Last 7 UTC days — count of completed quizzes per day (0–6 = oldest→today).
  List<int> get activityLast7Days {
    final List<int> buckets = List<int>.filled(7, 0);
    final DateTime now = DateTime.now().toUtc();
    for (final QuizHistoryItem h in history) {
      final DateTime? at = h.completedAt?.toUtc();
      if (at == null) {
        continue;
      }
      final int diff = now.difference(DateTime.utc(at.year, at.month, at.day)).inDays;
      if (diff >= 0 && diff < 7) {
        buckets[6 - diff] += 1;
      }
    }
    return buckets;
  }

  /// Last 30 UTC days — count of completed quizzes grouped into 7 equal buckets (0–6 = oldest→today).
  List<int> get activityLast30Days {
    final List<int> buckets = List<int>.filled(7, 0);
    final DateTime now = DateTime.now().toUtc();
    for (final QuizHistoryItem h in history) {
      final DateTime? at = h.completedAt?.toUtc();
      if (at == null) {
        continue;
      }
      final int diff = now.difference(DateTime.utc(at.year, at.month, at.day)).inDays;
      if (diff >= 0 && diff < 30) {
        final int idx = 6 - (diff * 7 ~/ 30);
        if (idx >= 0 && idx < 7) {
          buckets[idx] += 1;
        }
      }
    }
    return buckets;
  }

  /// All-time — count of completed quizzes grouped into 7 equal buckets spanning from oldest session to today.
  List<int> get activityAllTime {
    final List<int> buckets = List<int>.filled(7, 0);
    if (history.isEmpty) {
      return buckets;
    }
    final DateTime now = DateTime.now().toUtc();
    
    // Find the oldest date in history
    DateTime oldest = now;
    for (final QuizHistoryItem h in history) {
      final DateTime? at = h.completedAt?.toUtc();
      if (at != null && at.isBefore(oldest)) {
        oldest = at;
      }
    }
    
    final int maxDiff = now.difference(DateTime.utc(oldest.year, oldest.month, oldest.day)).inDays;
    final int rangeDays = maxDiff < 7 ? 7 : maxDiff;
    
    for (final QuizHistoryItem h in history) {
      final DateTime? at = h.completedAt?.toUtc();
      if (at == null) {
        continue;
      }
      final int diff = now.difference(DateTime.utc(at.year, at.month, at.day)).inDays;
      if (diff >= 0) {
        final int idx = 6 - (diff * 7 ~/ (rangeDays + 1));
        if (idx >= 0 && idx < 7) {
          buckets[idx] += 1;
        }
      }
    }
    return buckets;
  }
}

final statsOverviewProvider = FutureProvider.autoDispose<StatsOverview>((Ref ref) async {
  final profileRes = await ref.read(getProfileUseCaseProvider)();
  final profile = profileRes.fold((_) => throw Exception('profile'), (p) => p);
  final historyRes = await ref.read(getQuizHistoryUseCaseProvider)(page: 1, limit: 50);
  final history = historyRes.fold((_) => <QuizHistoryItem>[], (list) => list);
  final statsRes = await ref.read(getCategoryStatsUseCaseProvider)();
  final stats = statsRes.fold((_) => <CategoryStatEntity>[], (list) => list);
  return StatsOverview(profile: profile, history: history, categoryStats: stats);
});
