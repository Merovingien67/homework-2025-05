import 'package:flutter/material.dart';
import 'package:lab1/pages/repice_item_card.dart';
import '../design/size.dart';
import '../data/recipe_manager.dart';
import '../models/recipe.dart';

class RepiceList extends StatelessWidget {
  final List<Recipe> recipes = RecipeManager().getRecipes();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 45),
      child: ListView.separated(
        itemCount: recipes.length,
        padding: EdgeInsets.only(left: sideMarginsCard, right: sideMarginsCard),
        separatorBuilder: (BuildContext context, int index) {
          return const SizedBox(height: heightMarginsCard);
        },
        itemBuilder: (BuildContext context, int index) {
          final recipe = recipes[index];
          return ItemCard(recipe: recipe);
        },
      ),
    );
  }
}
