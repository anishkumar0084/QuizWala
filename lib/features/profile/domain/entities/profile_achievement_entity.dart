import 'package:equatable/equatable.dart';

/// One row from `GET /profile/me/achievements`.
class ProfileAchievement extends Equatable {
  const ProfileAchievement({
    required this.id,
    required this.title,
    required this.description,
    required this.unlocked,
    required this.progress,
    required this.target,
    required this.iconKey,
  });

  factory ProfileAchievement.fromJson(Map<String, dynamic> json) {
    return ProfileAchievement(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      unlocked: json['unlocked'] as bool? ?? false,
      progress: (json['progress'] as num?)?.toInt() ?? 0,
      target: (json['target'] as num?)?.toInt() ?? 1,
      iconKey: json['icon'] as String? ?? 'school',
    );
  }

  final String id;
  final String title;
  final String description;
  final bool unlocked;
  final int progress;
  final int target;
  /// Backend icon hint: bolt, school, etc.
  final String iconKey;

  @override
  List<Object?> get props =>
      <Object?>[id, title, description, unlocked, progress, target, iconKey];
}
