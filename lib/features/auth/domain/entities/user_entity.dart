import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.avatar,
    this.totalScore = 0,
    this.streak = 0,
    this.createdAt,
    this.targetExam = 'general',
  });

  final String id;
  final String name;
  final String email;
  final String? avatar;
  final int totalScore;
  final int streak;
  final DateTime? createdAt;

  /// Study goal slug: `neet`, `jee`, `general`, etc. Matches backend `users.target_exam`.
  final String targetExam;

  /// True when the home profile hint should show (empty or default offline display name).
  bool get wantsProfileNudge {
    final String n = name.trim();
    return n.isEmpty || n == 'NebulaQuiz Player';
  }

  @override
  List<Object?> get props =>
      <Object?>[id, name, email, avatar, totalScore, streak, createdAt, targetExam];
}
