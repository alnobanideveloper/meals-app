import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/providers/favourites_provider.dart';

class MealDetails extends ConsumerWidget {
  const MealDetails({super.key, required this.meal });

  final Meal meal;

  void _showSnackBar(BuildContext context , bool wasAdded){
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: wasAdded ?  Text("meal added to favourites!!") : Text("meal removed from favourites!!"))
    );
  }


  @override
  Widget build(BuildContext context , WidgetRef ref) {
    final favourites = ref.watch(favouritesMealsProvider);
    final isFavourite = favourites.contains(meal);

    return Scaffold(
      appBar: AppBar(
        title: Text(meal.title), 
      actions: [
        IconButton(onPressed: (){
          bool wasAdded =  ref.read(favouritesMealsProvider.notifier).toggleMealFavouriteStatus(meal);

          _showSnackBar(context , wasAdded);
        }, icon: Icon(isFavourite ? Icons.star : Icons.star_border))
      ],),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Card(
              clipBehavior: Clip.hardEdge,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Image.network(
                meal.imageUrl,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 12),
            Text(
              "Ingredients",
              
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(height: 12),
            for (var gradient in meal.ingredients)
              Text(
                gradient,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                ),
              ),
            SizedBox(height: 12),
            Text(
              "Steps",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold
              ),
            ),
            for (var step in meal.steps)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  step,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
              ),


          ],
        ),
      ),
    );
  }
  

}
