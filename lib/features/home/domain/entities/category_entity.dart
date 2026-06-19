import 'package:equatable/equatable.dart';

class CategoryEntity extends Equatable {
  const CategoryEntity({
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

  /// Server study goal (e.g. general, neet) for filtering home categories.
  final String goalSlug;

  @override
  List<Object?> get props => <Object?>[id, title, iconUrl, questionCount, goalSlug];
}
