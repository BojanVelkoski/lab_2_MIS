import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';
import '../services/meal_api_service.dart';
import '../widgets/recipe_details.dart';

class RecipeScreen extends StatefulWidget {
  // Ако нема id, се прикажува рандом рецепт
  final String? mealId;

  const RecipeScreen({super.key, this.mealId});

  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  final MealApiService api = MealApiService();
  late Future<Recipe> recipe;

  @override
  void initState() {
    super.initState();
    if (widget.mealId == null) {
      recipe = api.getRandomRecipe();
    } else {
      recipe = api.getRecipe(widget.mealId!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mealId == null ? 'Рандом рецепт' : 'Рецепт'),
      ),
      body: FutureBuilder(
        future: recipe,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Настана грешка'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          return RecipeDetails(recipe: snapshot.data!);
        },
      ),
    );
  }
}
