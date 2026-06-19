import 'package:nebula_quiz_ai/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    super.avatar,
    super.totalScore,
    super.streak,
    super.createdAt,
    super.targetExam,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      avatar: json['avatar'] as String?,
      totalScore: (json['totalScore'] as num?)?.toInt() ?? 0,
      streak: (json['streak'] as num?)?.toInt() ?? 0,
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt'] as String) : null,
      targetExam: (json['targetExam'] ?? json['target_exam']) as String? ?? 'general',
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'email': email,
      'avatar': avatar,
      'totalScore': totalScore,
      'streak': streak,
      'createdAt': createdAt?.toIso8601String(),
      'targetExam': targetExam,
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? avatar,
    int? totalScore,
    int? streak,
    DateTime? createdAt,
    String? targetExam,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      totalScore: totalScore ?? this.totalScore,
      streak: streak ?? this.streak,
      createdAt: createdAt ?? this.createdAt,
      targetExam: targetExam ?? this.targetExam,
    );
  }
}
