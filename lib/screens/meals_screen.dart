import 'package:flutter/material.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/screens/meal_details.dart';
import 'package:meals_app/widgets/meal_item.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key,  this.title, required this.meals});

  final String? title;
  final List<Meal> meals;

  void navigateToDetails(BuildContext context  , Meal meal){
    Navigator.push(context, MaterialPageRoute(builder: (ctx) => MealDetails(meal: meal))) ;
  }

  @override
  Widget build(BuildContext context) {
    Widget content = ListView.builder(
      
        itemCount: meals.length,
        itemBuilder: (context, index) => MealItem(meal: meals[index] , onTap: (){navigateToDetails(context, meals[index]);} 
        ),
    
      );

    if(meals.isEmpty){
      content = Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("No meals available" , style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            color: Theme.of(context).colorScheme.onBackground
          )),
          SizedBox(height: 16,),
          Text("Try Selecting other category !!" , style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Theme.of(context).colorScheme.onBackground
          ),)
        ],
      ),
      );
    }
      
    if(title == null){
      return content;
    }

      
    return Scaffold(
      appBar: AppBar(title: Text(title!)),
      body: content
    );
  }
}
