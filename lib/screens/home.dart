import 'package:flutter/material.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/foods/foods.dart';
import 'package:flutter_nutrient_tracker/screens/nutrients_display.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<FoodWithQuantity> addedFoods = List.empty(growable: true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Nutrient tracking app"),
      ),
      body: SingleChildScrollView(
        child: Expanded(
          child: ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: addedFoods.length,
            itemBuilder: (context, index) {
              return Row(
                children: [
                  Text(addedFoods[index].name),
                  Text("${addedFoods[index].quantity}g"),
                  IconButton(
                    onPressed: () => setState(() => addedFoods.removeAt(index)),
                    icon: Icon(Icons.delete),
                  ),
                ],
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("Add food"),
                content: Column(
                  children: [
                    NutrientsDisplay(
                      food: foods.entries.first.value,
                      quantity: 150,
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
