import 'package:equatable/equatable.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_inventory.dart';

class ProfileEntity extends Equatable {
  const ProfileEntity({
    required this.name,
    required this.email,
    this.avatarUrl,
    this.targetExam = 'general',
    this.memberSince,
    this.totalScore = 0,
    this.streak = 0,
    this.gamesPlayed = 0,
    this.gems = 0,
    this.dailyRewardCanClaim = false,
    this.dailyRewardGems = 5,
    this.livesCurrent = 0,
    this.livesMax = 5,
    this.livesNextRefillAt,
    this.inventory = ProfileInventory.empty,
    this.isPremium = false,
  });

  final String name;
  final String email;
  final String? avatarUrl;

  /// Same slugs as auth / `users.target_exam`.
  final String targetExam;
  final DateTime? memberSince;
  final int totalScore;
  final int streak;
  final int gamesPlayed;

  /// In-app currency from the server.
  final int gems;

  /// Whether `POST …/daily-reward/claim` will succeed (UTC day).
  final bool dailyRewardCanClaim;

  /// Gems offered when [dailyRewardCanClaim] is true (from remote config).
  final int dailyRewardGems;

  /// Quiz hearts from `GET /profile/me` (`lives`).
  final int livesCurrent;
  final int livesMax;

  /// ISO from server when below [livesMax].
  final DateTime? livesNextRefillAt;

  /// Power-ups owned (`GET /profile/me` → `inventory`).
  final ProfileInventory inventory;

  final bool isPremium;

  @override
  List<Object?> get props => <Object?>[
        name,
        email,
        avatarUrl,
        targetExam,
        memberSince,
        totalScore,
        streak,
        gamesPlayed,
        gems,
        dailyRewardCanClaim,
        dailyRewardGems,
        livesCurrent,
        livesMax,
        livesNextRefillAt,
        inventory,
        isPremium,
      ];
}
