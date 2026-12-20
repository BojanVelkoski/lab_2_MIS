import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/recipe.dart';

class RecipeDetails extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetails({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Image.network(recipe.imageUrl, height: 300),
        const SizedBox(height: 16),
        Text(
          recipe.name,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        const Text('Состојки', style: TextStyle(fontSize: 20)),
        const SizedBox(height: 8),
        for (var ingredient in recipe.ingredients) Text('• $ingredient'),
        const SizedBox(height: 16),
        const Text('Инструкции', style: TextStyle(fontSize: 20)),
        const SizedBox(height: 8),
        Text(recipe.instructions),
        const SizedBox(height: 16),
        if (recipe.youtubeUrl.isNotEmpty)
          ElevatedButton(
            onPressed: () {
              launchUrl(Uri.parse(recipe.youtubeUrl));
            },
            child: const Text('Гледај на YouTube'),
          ),
      ],
    );
  }
}
