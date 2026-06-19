import 'package:nebula_quiz_ai/features/home/domain/entities/category_entity.dart';

class CategoryModel extends CategoryEntity {
  const CategoryModel({
    required super.id,
    required super.title,
    super.iconUrl,
    super.questionCount,
    super.goalSlug,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      iconUrl: json['iconUrl'] as String?,
      questionCount: (json['questionCount'] as num?)?.toInt() ?? 0,
      goalSlug: json['goalSlug'] as String? ?? 'general',
    );
  }
}
