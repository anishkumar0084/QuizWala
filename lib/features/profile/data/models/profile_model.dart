import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_inventory.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_entity.dart';

class ProfileModel extends ProfileEntity {
  const ProfileModel({
    required super.name,
    required super.email,
    super.avatarUrl,
    super.targetExam,
    super.memberSince,
    super.totalScore,
    super.streak,
    super.gamesPlayed,
    super.gems,
    super.dailyRewardCanClaim,
    super.dailyRewardGems,
    super.livesCurrent,
    super.livesMax,
    super.livesNextRefillAt,
    super.inventory,
    super.isPremium,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic>? dr = json['dailyReward'] as Map<String, dynamic>?;
    final Map<String, dynamic>? lv = json['lives'] as Map<String, dynamic>?;
    final Object? ms = json['createdAt'] ?? json['memberSince'];
    final String? nrs = lv?['nextRefillAt'] as String? ?? lv?['next_refill_at'] as String?;
    return ProfileModel(
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      avatarUrl: json['avatarUrl'] as String?,
      targetExam: ((json['targetExam'] ?? json['target_exam']) as String? ?? 'general').trim().toLowerCase(),
      memberSince: ms != null ? DateTime.tryParse(ms as String) : null,
      totalScore: (json['totalScore'] as num?)?.toInt() ?? 0,
      streak: (json['streak'] as num?)?.toInt() ?? 0,
      gamesPlayed: (json['gamesPlayed'] as num?)?.toInt() ?? 0,
      gems: (json['gems'] as num?)?.toInt() ?? 0,
      dailyRewardCanClaim: dr?['canClaim'] == true,
      dailyRewardGems: (dr?['rewardGems'] as num?)?.toInt() ?? 5,
      livesCurrent: (lv?['current'] as num?)?.toInt() ?? 0,
      livesMax: (lv?['max'] as num?)?.toInt() ?? 5,
      livesNextRefillAt: nrs != null ? DateTime.tryParse(nrs) : null,
      inventory: ProfileInventory.fromJson(json['inventory']),
      isPremium: json['isPremium'] as bool? ?? false,
    );
  }
}
