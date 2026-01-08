import 'package:flutter/material.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/foods/foods.dart';
import 'package:flutter_nutrient_tracker/screens/nutrients_display.dart';

class AddFoodsDialog extends StatefulWidget {
  const AddFoodsDialog({super.key, required this.addFoodAndClose});

  final void Function(FoodWithName food) addFoodAndClose;

  @override
  State<AddFoodsDialog> createState() => _AddFoodsDialogState();
}

class _AddFoodsDialogState extends State<AddFoodsDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Add food"),
      content: Column(
        children: [
          NutrientsDisplay(food: foods.entries.first.value.for_mass(150)),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            widget.addFoodAndClose(
              FoodWithName(
                food: foods.entries.first.value.for_mass(150),
                name: foods.entries.first.key,
              ),
            );
          },
          child: Text("OK"),
        ),
      ],
    );
  }
}
