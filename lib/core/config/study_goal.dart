class StudyGoal {
  final String slug;
  final String name;
  final String? nameHindi;
  final String? description;
  final int sortOrder;

  const StudyGoal({
    required this.slug,
    required this.name,
    this.nameHindi,
    this.description,
    required this.sortOrder,
  });

  factory StudyGoal.fromJson(Map<String, dynamic> json) {
    return StudyGoal(
      slug: json['slug'] as String? ?? '',
      name: json['name'] as String? ?? '',
      nameHindi: json['nameHindi'] as String?,
      description: json['description'] as String?,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'slug': slug,
      'name': name,
      'nameHindi': nameHindi,
      'description': description,
      'sortOrder': sortOrder,
    };
  }
}
