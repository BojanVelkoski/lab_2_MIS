class Recipe {
  final String name;
  final String imageUrl;
  final String instructions;
  final String youtubeUrl;
  final List<String> ingredients;

  Recipe({
    required this.name,
    required this.imageUrl,
    required this.instructions,
    required this.youtubeUrl,
    required this.ingredients,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    // Состојките се во полиња strIngredient1 до strIngredient20
    List<String> ingredients = [];
    for (int i = 1; i <= 20; i++) {
      String ingredient = json['strIngredient$i'] ?? '';
      String measure = json['strMeasure$i'] ?? '';
      if (ingredient.trim().isNotEmpty) {
        ingredients.add('$ingredient - $measure');
      }
    }

    return Recipe(
      name: json['strMeal'],
      imageUrl: json['strMealThumb'],
      instructions: json['strInstructions'] ?? '',
      youtubeUrl: json['strYoutube'] ?? '',
      ingredients: ingredients,
    );
  }
}
