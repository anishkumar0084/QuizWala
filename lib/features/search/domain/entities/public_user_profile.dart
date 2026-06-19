import 'package:equatable/equatable.dart';

class PublicUserProfile extends Equatable {
  const PublicUserProfile({
    required this.id,
    required this.name,
    this.avatarUrl,
    this.targetExam = 'general',
    this.totalScore = 0,
    this.streak = 0,
    this.gamesPlayed = 0,
    this.rank,
    this.totalPlayers = 0,
    this.recentQuiz,
  });

  final String id;
  final String name;
  final String? avatarUrl;
  final String targetExam;
  final int totalScore;
  final int streak;
  final int gamesPlayed;
  final int? rank;
  final int totalPlayers;
  final PublicUserRecentQuiz? recentQuiz;

  factory PublicUserProfile.fromJson(Map<String, dynamic> json) {
    final Object? recent = json['recentQuiz'];
    return PublicUserProfile(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      avatarUrl: json['avatar'] as String?,
      targetExam: json['targetExam'] as String? ?? 'general',
      totalScore: (json['totalScore'] as num?)?.toInt() ?? 0,
      streak: (json['streak'] as num?)?.toInt() ?? 0,
      gamesPlayed: (json['gamesPlayed'] as num?)?.toInt() ?? 0,
      rank: (json['rank'] as num?)?.toInt(),
      totalPlayers: (json['totalPlayers'] as num?)?.toInt() ?? 0,
      recentQuiz: recent is Map<String, dynamic> ? PublicUserRecentQuiz.fromJson(recent) : null,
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

  String handleSlug() {
    final String slug = name.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_');
    return slug.isEmpty ? 'player' : slug;
  }

  @override
  List<Object?> get props =>
      <Object?>[id, name, avatarUrl, targetExam, totalScore, streak, gamesPlayed, rank, totalPlayers, recentQuiz];
}

class PublicUserRecentQuiz extends Equatable {
  const PublicUserRecentQuiz({
    this.categoryName,
    this.score = 0,
    this.correctCount = 0,
    this.totalQuestions = 0,
    this.completedAt,
  });

  final String? categoryName;
  final int score;
  final int correctCount;
  final int totalQuestions;
  final DateTime? completedAt;

  factory PublicUserRecentQuiz.fromJson(Map<String, dynamic> json) {
    final String? raw = json['completedAt'] as String?;
    return PublicUserRecentQuiz(
      categoryName: json['categoryName'] as String?,
      score: (json['score'] as num?)?.toInt() ?? 0,
      correctCount: (json['correctCount'] as num?)?.toInt() ?? 0,
      totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
      completedAt: raw != null && raw.isNotEmpty ? DateTime.tryParse(raw) : null,
    );
  }

  @override
  List<Object?> get props => <Object?>[categoryName, score, correctCount, totalQuestions, completedAt];
}
