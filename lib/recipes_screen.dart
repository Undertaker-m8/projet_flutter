import 'dart:convert';
import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'recipe.dart';
import 'details_screen.dart';
import 'add_recipe_screen.dart';

class RecipesScreen extends StatefulWidget {
  const RecipesScreen({super.key});

  @override
  _RecipesScreenState createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  final _dbHelper = DatabaseHelper.instance;
  List<Recipe> _recipes = [];

  @override
  void initState() {
    super.initState();
    _refreshRecipes();
  }

  Future<void> _refreshRecipes() async {
    final recipes = await _dbHelper.readAllRecipes();
    setState(() => _recipes = recipes);
  }

  Future<void> _openAddRecipe({Recipe? recipe}) async {
    final changed = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddRecipeScreen(recipe: recipe),
      ),
    );
    if (changed == true) {
      _refreshRecipes();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recettes')),
      body: _recipes.isEmpty
          ? const Center(child: Text('Aucune recette. Ajoute avec le +'))
          : ListView.builder(
              itemCount: _recipes.length,
              itemBuilder: (context, index) {
                final recipe = _recipes[index];
                return ListTile(
                  leading: recipe.imageBase64 != null
                      ? CircleAvatar(
                          backgroundImage:
                              MemoryImage(base64Decode(recipe.imageBase64!)),
                          radius: 25,
                        )
                      : const CircleAvatar(child: Icon(Icons.restaurant)),
                  title: Text(recipe.name),
                  subtitle: Text('${recipe.prepTime} min'),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailsScreen(recipe: recipe),
                    ),
                  ),
                  onLongPress: () => _openAddRecipe(recipe: recipe), // édition
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAddRecipe(), // ajout
        child: const Icon(Icons.add),
      ),
    );
  }
}
