import 'package:flutter_riverpod/legacy.dart';
import 'package:meals_app/models/meal.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavouritesMealsNotifier extends StateNotifier<List<Meal>> {
  FavouritesMealsNotifier() : super([]);

  Future<void> _saveFavorites(List<Meal> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    final mealIds = favorites.map((meal) => meal.id).toList();
    await prefs.setStringList('favoriteMealIds', mealIds);
  }

  void setFavorites(List<Meal> meals) {
    state = meals;
    _saveFavorites(meals);
  }

  bool toggleMealFavouriteStatus(Meal meal) {
    final isFavourite = state.contains(meal);

    if (isFavourite) {
      state = state.where((m) => m.id != meal.id).toList();
      _saveFavorites(state);
      return false;
    } else {
      state = [...state, meal];
      _saveFavorites(state);
      return true;
    }
  }
}

final favouritesMealsProvider =
    StateNotifierProvider<FavouritesMealsNotifier, List<Meal>>(
  (ref) => FavouritesMealsNotifier(),
);
