import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/meal.dart';
import '../models/meal_category.dart';
import '../models/recipe.dart';

class MealApiService {
  final String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<MealCategory>> getCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/categories.php'));
    final data = jsonDecode(response.body);

    List<MealCategory> categories = [];
    for (var item in data['categories']) {
      categories.add(MealCategory.fromJson(item));
    }
    return categories;
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    final response = await http.get(
      Uri.parse('$baseUrl/filter.php?c=$category'),
    );
    final data = jsonDecode(response.body);

    List<Meal> meals = [];
    for (var item in data['meals'] ?? []) {
      meals.add(Meal.fromJson(item));
    }
    return meals;
  }

  Future<List<Meal>> searchMeals(String query, String category) async {
    final text = Uri.encodeComponent(query);
    final response = await http.get(Uri.parse('$baseUrl/search.php?s=$text'));
    final data = jsonDecode(response.body);

    // API-то враќа јадења од сите категории, се земаат само од избраната
    List<Meal> meals = [];
    for (var item in data['meals'] ?? []) {
      if (item['strCategory'] == category) {
        meals.add(Meal.fromJson(item));
      }
    }
    return meals;
  }

  Future<Recipe> getRecipe(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/lookup.php?i=$id'));
    final data = jsonDecode(response.body);
    return Recipe.fromJson(data['meals'][0]);
  }

  Future<Recipe> getRandomRecipe() async {
    final response = await http.get(Uri.parse('$baseUrl/random.php'));
    final data = jsonDecode(response.body);
    return Recipe.fromJson(data['meals'][0]);
  }
}
