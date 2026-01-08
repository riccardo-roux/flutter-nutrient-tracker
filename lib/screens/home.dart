import 'package:flutter/material.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/screens/add_foods.dart';
import 'package:flutter_nutrient_tracker/screens/nutrients_display.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<FoodWithName> addedFoods = List.empty(growable: true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Nutrient tracking app"),
      ),
      body: ListView.builder(
        itemCount: addedFoods.length + 1,
        itemBuilder: (context, index) {
          if (index == addedFoods.length) {
            final total = Food.zero();

            for (int i = 0; i < addedFoods.length; i++) {
              total.add(addedFoods[i].food);
            }

            return NutrientsDisplay(food: total);
          }

          return Row(
            children: [
              Text(
                "${addedFoods[index].name} - ${addedFoods[index].food.mass}g",
              ),
              IconButton(
                onPressed: () => setState(() => addedFoods.removeAt(index)),
                icon: Icon(Icons.delete, color: Colors.red),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AddFoodsDialog(
                addFoodAndClose: (food) {
                  setState(() {
                    addedFoods.add(food);
                  });
                  Navigator.pop(context);
                },
              );
            },
          );
        },
      ),
    );
  }
}
