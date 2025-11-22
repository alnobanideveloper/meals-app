import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/providers/meals_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum Filter { glutenFree, lactoseFree, vegetarian, vegan }

class FiltersNotifier extends StateNotifier<Map<Filter , bool>> {
  FiltersNotifier() : super({ 
    Filter.glutenFree: false,
          Filter.lactoseFree: false,
          Filter.vegetarian: false,
          Filter.vegan: false
          });

  void setFilters(Map<Filter,bool> filters) async {
      state = filters;
      final prefs = await SharedPreferences.getInstance();
      for (final filter in filters.entries) {
        prefs.setBool(filter.key.name, filter.value);
      }
  }

  void setFilter(Filter filter , bool isFiltered) {
    state = {
      ...state ,
      filter : isFiltered
    };
    setFilters(state);
  }
}

final filtersProvider = StateNotifierProvider<FiltersNotifier,Map<Filter,bool>>((ref) => FiltersNotifier(),);

final availableMealsProvider = Provider((ref){
  var meals = ref.watch(mealsProvider);
   var filters = ref.watch(filtersProvider);

  return meals.where((meal) {
      if(filters[Filter.glutenFree]! && !meal.isGlutenFree ) {
        return false;
      }

      if(filters[Filter.lactoseFree]! && !meal.isLactoseFree ) {
        return false;
      }

      if(filters[Filter.vegan]! && !meal.isVegan ) {
        return false;
      }

      if(filters[Filter.vegetarian]! && !meal.isVegetarian ) {
        return false;
      }


        return true;
    }).toList();
});