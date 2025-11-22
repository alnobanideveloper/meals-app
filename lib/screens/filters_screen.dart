import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/widgets/switch_item.dart';
import 'package:meals_app/providers/filters_provider.dart';

class FiltersScreen extends ConsumerWidget {
  const FiltersScreen({super.key});

  @override
  Widget build(BuildContext context , WidgetRef ref) {
    var currentFilters = ref.watch(filtersProvider);

    return Scaffold(
      appBar: AppBar(title: Text("Filters")),
      body: Column(
          children: [
            MySwitchItem(
              title: "Gluten-free",
              subtitle: "Only include gluten-free meals",
              value: currentFilters[Filter.glutenFree]! ,
              onChanged: (val) {
               ref.read(filtersProvider.notifier).setFilter(Filter.glutenFree, val);
              },
            ),
            MySwitchItem(
              title: "Vegan",
              subtitle: "Only include vegan meals",
              value: currentFilters[Filter.vegan]! ,
              onChanged: (val) {
               ref.read(filtersProvider.notifier).setFilter(Filter.vegan, val);
              },
            ),
            MySwitchItem(
              title: "Lactose-free",
              subtitle: "Only include lactose-free meals",
              value: currentFilters[Filter.lactoseFree]! ,
              onChanged: (val) {
               ref.read(filtersProvider.notifier).setFilter(Filter.lactoseFree, val);
              },
            ),
            MySwitchItem(
              title: "Vegetarian",
              subtitle: "Only include vegetarian meals",
              value: currentFilters[Filter.vegetarian]! ,
              onChanged: (val) {
               ref.read(filtersProvider.notifier).setFilter(Filter.vegetarian, val);
              },
            ),
          ],
        ),
      );
}
}
