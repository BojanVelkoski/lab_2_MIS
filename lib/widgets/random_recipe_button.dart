import 'package:material_ui/material_ui.dart';

import '../screens/recipe_screen.dart';

class RandomRecipeButton extends StatelessWidget {
  const RandomRecipeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Рандом рецепт',
      icon: const Icon(Icons.casino),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const RecipeScreen()),
        );
      },
    );
  }
}
