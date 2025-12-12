import 'package:flutter/material.dart';
import 'package:lab_3/models/Meal.dart';
import 'package:lab_3/screens/recipe_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Meal> favoriteMeals;
  final void Function(Meal meal) onToggleFavoriteMeal;

  const FavoritesScreen({
    Key? key,
    required this.favoriteMeals,
    required this.onToggleFavoriteMeal,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: favoriteMeals.isEmpty
          ? const Center(
        child: Text(
          "No favorite meals yet.",
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        itemCount: favoriteMeals.length,
        itemBuilder: (context, index) {
          final meal = favoriteMeals[index];
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                meal.thumbnail,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(meal.name),
            trailing: IconButton(
              icon: const Icon(Icons.favorite, color: Colors.red),
              onPressed: () {
                onToggleFavoriteMeal(meal);
              },
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MealDetailScreen(mealId: meal.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
