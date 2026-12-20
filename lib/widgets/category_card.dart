import 'package:material_ui/material_ui.dart';

import '../models/meal_category.dart';

class CategoryCard extends StatelessWidget {
  final MealCategory category;
  final VoidCallback onTap;

  const CategoryCard({super.key, required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(category.imageUrl, width: 80),
        title: Text(category.name),
        subtitle: Text(
          category.description,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        onTap: onTap,
      ),
    );
  }
}
