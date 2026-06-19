class QuestsOverview {
  const QuestsOverview({
    required this.quests,
    required this.summary,
  });

  factory QuestsOverview.fromJson(Map<String, dynamic> json) {
    final List<dynamic> raw = json['quests'] as List<dynamic>? ?? <dynamic>[];
    return QuestsOverview(
      quests: raw.map((dynamic e) => QuestItem.fromJson(e as Map<String, dynamic>)).toList(),
      summary: QuestsSummary.fromJson(json['summary'] as Map<String, dynamic>? ?? <String, dynamic>{}),
    );
  }

  final List<QuestItem> quests;
  final QuestsSummary summary;
}

class QuestsSummary {
  const QuestsSummary({
    required this.dailyDone,
    required this.dailyTotal,
    required this.completedLast30Days,
    required this.xpEarnedLast30Days,
    required this.activeIncomplete,
    required this.gemsEarnedLast30Days,
  });

  factory QuestsSummary.fromJson(Map<String, dynamic> json) {
    return QuestsSummary(
      dailyDone: _asInt(json['dailyDone']),
      dailyTotal: _asInt(json['dailyTotal']),
      completedLast30Days: _asInt(json['completedLast30Days']),
      xpEarnedLast30Days: _asInt(json['xpEarnedLast30Days']),
      activeIncomplete: _asInt(json['activeIncomplete']),
      gemsEarnedLast30Days: _asInt(json['gemsEarnedLast30Days']),
    );
  }

  final int dailyDone;
  final int dailyTotal;
  final int completedLast30Days;
  final int xpEarnedLast30Days;
  final int activeIncomplete;
  final int gemsEarnedLast30Days;
}

class QuestItem {
  const QuestItem({
    required this.id,
    required this.tab,
    required this.iconEmoji,
    required this.difficulty,
    required this.title,
    required this.description,
    required this.target,
    required this.current,
    required this.rewardXp,
    required this.rewardGems,
    required this.expiresAt,
    required this.completed,
    required this.claimable,
    required this.claimed,
  });

  factory QuestItem.fromJson(Map<String, dynamic> json) {
    return QuestItem(
      id: json['id'] as String? ?? '',
      tab: json['tab'] as String? ?? 'daily',
      iconEmoji: json['iconEmoji'] as String? ?? '⭐',
      difficulty: json['difficulty'] as String? ?? 'medium',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      target: _asInt(json['target'], min: 1),
      current: _asInt(json['current']),
      rewardXp: _asInt(json['rewardXp']),
      rewardGems: _asInt(json['rewardGems']),
      expiresAt: json['expiresAt'] as String? ?? '',
      completed: json['completed'] as bool? ?? false,
      claimable: json['claimable'] as bool? ?? false,
      claimed: json['claimed'] as bool? ?? false,
    );
  }

  final String id;
  final String tab;
  final String iconEmoji;
  final String difficulty;
  final String title;
  final String description;
  final int target;
  final int current;
  final int rewardXp;
  final int rewardGems;
  final String expiresAt;
  final bool completed;
  final bool claimable;
  final bool claimed;
}

int _asInt(Object? v, {int min = 0}) {
  if (v is int) {
    return v < min ? min : v;
  }
  if (v is num) {
    final int n = v.toInt();
    return n < min ? min : n;
  }
  return min;
}
