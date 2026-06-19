import 'package:equatable/equatable.dart';

class SearchPlayer extends Equatable {
  const SearchPlayer({
    required this.id,
    required this.name,
    this.avatarUrl,
    this.totalScore = 0,
    this.streak = 0,
    this.targetExam = 'general',
    this.rank,
  });

  final String id;
  final String name;
  final String? avatarUrl;
  final int totalScore;
  final int streak;
  final String targetExam;
  final int? rank;

  factory SearchPlayer.fromJson(Map<String, dynamic> json) {
    return SearchPlayer(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      avatarUrl: json['avatar'] as String?,
      totalScore: (json['totalScore'] as num?)?.toInt() ?? 0,
      streak: (json['streak'] as num?)?.toInt() ?? 0,
      targetExam: json['targetExam'] as String? ?? 'general',
      rank: (json['rank'] as num?)?.toInt(),
    );
  }

  String initials() {
    final String trimmed = name.trim();
    if (trimmed.isEmpty) {
      return '?';
    }
    final List<String> parts = trimmed.split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
    }
    return trimmed.length >= 2 ? trimmed.substring(0, 2).toUpperCase() : trimmed[0].toUpperCase();
  }

  @override
  List<Object?> get props => <Object?>[id, name, avatarUrl, totalScore, streak, targetExam, rank];
}

class SearchTopic extends Equatable {
  const SearchTopic({
    required this.id,
    required this.title,
    this.iconUrl,
    this.questionCount = 0,
    this.goalSlug = 'general',
  });

  final String id;
  final String title;
  final String? iconUrl;
  final int questionCount;
  final String goalSlug;

  factory SearchTopic.fromJson(Map<String, dynamic> json) {
    return SearchTopic(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      iconUrl: json['iconUrl'] as String?,
      questionCount: (json['questionCount'] as num?)?.toInt() ?? 0,
      goalSlug: json['goalSlug'] as String? ?? 'general',
    );
  }

  @override
  List<Object?> get props => <Object?>[id, title, iconUrl, questionCount, goalSlug];
}

class SearchTrendingQuiz extends Equatable {
  const SearchTrendingQuiz({
    required this.categoryId,
    required this.title,
    this.iconUrl,
    this.playsToday = 0,
  });

  final String categoryId;
  final String title;
  final String? iconUrl;
  final int playsToday;

  factory SearchTrendingQuiz.fromJson(Map<String, dynamic> json) {
    return SearchTrendingQuiz(
      categoryId: json['categoryId'] as String,
      title: json['title'] as String? ?? '',
      iconUrl: json['iconUrl'] as String?,
      playsToday: (json['playsToday'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  List<Object?> get props => <Object?>[categoryId, title, iconUrl, playsToday];
}

class SearchResults extends Equatable {
  const SearchResults({
    this.players = const <SearchPlayer>[],
    this.topics = const <SearchTopic>[],
    this.trending = const <SearchTrendingQuiz>[],
  });

  static const SearchResults empty = SearchResults();

  final List<SearchPlayer> players;
  final List<SearchTopic> topics;
  final List<SearchTrendingQuiz> trending;

  factory SearchResults.fromJson(Map<String, dynamic> json) {
    return SearchResults(
      players: (json['players'] as List<dynamic>? ?? const <dynamic>[])
          .whereType<Map<String, dynamic>>()
          .map(SearchPlayer.fromJson)
          .toList(),
      topics: (json['topics'] as List<dynamic>? ?? const <dynamic>[])
          .whereType<Map<String, dynamic>>()
          .map(SearchTopic.fromJson)
          .toList(),
      trending: (json['trending'] as List<dynamic>? ?? const <dynamic>[])
          .whereType<Map<String, dynamic>>()
          .map(SearchTrendingQuiz.fromJson)
          .toList(),
    );
  }

  @override
  List<Object?> get props => <Object?>[players, topics, trending];
}
