import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/providers/favourites_provider.dart';
import 'package:meals_app/screens/categories_screen.dart';
import 'package:meals_app/screens/filters_screen.dart';
import 'package:meals_app/screens/meals_screen.dart';
import 'package:meals_app/widgets/main_drawer.dart';
import 'package:meals_app/widgets/meal_search_delegate.dart';
import 'package:meals_app/providers/meals_provider.dart';
import 'package:meals_app/providers/filters_provider.dart';

var kInitialFilters = {
  Filter.glutenFree : false,
  Filter.lactoseFree : false,
  Filter.vegan : false,
  Filter.vegetarian : false
};

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() {
    return TabsScreenState();
  }
}

class TabsScreenState extends ConsumerState<TabsScreen> {

  var titleBar = "your categories";
  int _selectedPageIndex = 0;



  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  void _selectScreen(String selectedScreen)async{
     Navigator.of(context).pop();
    if(selectedScreen == "filters"){
      await Navigator.of(context).push<Map<Filter , bool>>(MaterialPageRoute(builder: (ctx) => FiltersScreen()));
 
    }
  }

  @override
  Widget build(BuildContext context) {
    //ref.read
    //ref.watch
    var meals = ref.watch(mealsProvider);
    var availableMeals = ref.watch(availableMealsProvider);

    Widget activePage =  CategoriesScreen(availableMeals: availableMeals,);

    if(_selectedPageIndex == 1){
      activePage =  MealsScreen(meals: ref.watch(favouritesMealsProvider));
      titleBar = "your favourites";
    }


   return Scaffold(
    appBar: AppBar(      
      title: Text(titleBar),
      actions: [
        IconButton(
          onPressed: () {
            showSearch(
              context: context,
              delegate: MealSearchDelegate(),
            );
          },
          icon: const Icon(Icons.search),
        ),
      ],
      ),
      body: activePage,
      drawer: MainDrawer(onSelectScreen: _selectScreen,),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedPageIndex,
        onTap: _selectPage , 
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.set_meal) , label: "categories"),
        BottomNavigationBarItem(icon: Icon(Icons.star) , label: "Favourites")
      ],
      ),
   );
  }

}