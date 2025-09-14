import '../models/recipe.dart';
import '../design/images.dart';

class RecipeManager {
  List<Recipe> getRecipes() {
    return [
      Recipe(
        id: 1,
        name: 'Лосось в соусе терияки',
        duration: 45,
        photo: recipe1Image,
      ),
      Recipe(
        id: 2,
        name: 'Поке боул с сыром тофу',
        duration: 35,
        photo: recipe2Image,
      ),
      Recipe(
        id: 2,
        name: 'Стейк из говядины по-грузински с кукурузой',
        duration: 35,
        photo: recipe3Image,
      ),
      Recipe(
        id: 2,
        name: 'Тосты с голубикой и бананом',
        duration: 35,
        photo: recipe4Image,
      ),
      Recipe(
        id: 2,
        name: 'Паста с морепродуктами',
        duration: 35,
        photo: recipe5Image,
      ),
      Recipe(
        id: 2,
        name: 'Бургер с двумя котлетами',
        duration: 35,
        photo: recipe6Image,
      ),
      Recipe(
        id: 2,
        name: 'Пицца Маргарита домашняя',
        duration: 35,
        photo: recipe7Image,
      ),
    ];
  }
}
