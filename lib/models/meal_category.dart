class MealCategory {
  final String name;
  final String imageUrl;
  final String description;

  MealCategory({
    required this.name,
    required this.imageUrl,
    required this.description,
  });

  factory MealCategory.fromJson(Map<String, dynamic> json) {
    return MealCategory(
      name: json['strCategory'],
      imageUrl: json['strCategoryThumb'],
      description: json['strCategoryDescription'],
    );
  }
}
