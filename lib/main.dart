import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/providers/favourites_provider.dart';
import 'package:meals_app/providers/filters_provider.dart';
import 'package:meals_app/screens/tabs_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final theme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    brightness: Brightness.dark,
    seedColor: const Color.fromARGB(255, 131, 57, 0),
  ),
  textTheme: GoogleFonts.latoTextTheme(),
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  // Load filters
  final filters = {
    Filter.glutenFree: prefs.getBool(Filter.glutenFree.name) ?? false,
    Filter.lactoseFree: prefs.getBool(Filter.lactoseFree.name) ?? false,
    Filter.vegetarian: prefs.getBool(Filter.vegetarian.name) ?? false,
    Filter.vegan: prefs.getBool(Filter.vegan.name) ?? false,
  };

  // Load favorites
  final favoriteMealIds = prefs.getStringList('favoriteMealIds') ?? [];
  final favoriteMeals = dummyMeals.where((meal) => favoriteMealIds.contains(meal.id)).toList();

  runApp(
    ProviderScope(
      overrides: [
        filtersProvider.overrideWith((ref) {
          final notifier = FiltersNotifier();
          notifier.setFilters(filters);
          return notifier;
        }),
        favouritesMealsProvider.overrideWith((ref) {
          final notifier = FavouritesMealsNotifier();
          (notifier).setFavorites(favoriteMeals);
          return notifier;
        }),
      ],
      child: const App(),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false, theme: theme, home: TabsScreen());
  }
}