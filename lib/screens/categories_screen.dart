import 'package:flutter/material.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/models/category.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/screens/meals_screen.dart';
import 'package:meals_app/widgets/category_grid_item.dart';

class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key , required this.availableMeals});

  List<Meal> availableMeals;

  void _navigatoToMeals(BuildContext context , Category category ){
    List<Meal> filteredMeals = availableMeals.where((meal)=> meal.categories.contains(category.id)).toList();
    Navigator.push(context, MaterialPageRoute(builder: (ctx) => MealsScreen(title: category.title, meals: filteredMeals )));
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2 , 
        childAspectRatio: 1.5,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        ),
      
        children: [
          //availableCategory.map(() => )
          for(final category in availableCategories)
          CategoryGridItem(category: category , onTap: (){
            _navigatoToMeals(context, category);
          },)
        ],) ,
    );
  }


}