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
  String? selectedFoodId;

  TextEditingController quantityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Add food"),
      content: Column(
        children: [
          ListView.builder(
            itemCount: foods.length + 2,
            itemBuilder: (context, index) {
              if (index < foods.length) {
                final item = foods.entries.elementAt(index);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (selectedFoodId == item.key) {
                        selectedFoodId = null;
                      } else {
                        selectedFoodId = item.key;
                      }
                    });
                  },
                  child: Column(
                    children: [
                      Text(
                        item.key,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                );
              }

              if (index == foods.length) {
                return TextField(
                  controller: quantityController,
                  decoration: InputDecoration(hint: Text("Quantity in grams")),
                );
              }

              if (index == foods.length + 1) {
                if (selectedFoodId != null) {
                  return NutrientsDisplay(
                    food: foods[selectedFoodId]!.for_mass(
                      double.tryParse(quantityController.text) ?? 0,
                    ),
                  );
                }
              }

              return null;
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: selectedFoodId == null
              ? null
              : () {
                  final food = foods[selectedFoodId];

                  if (food == null) return;

                  widget.addFoodAndClose(
                    FoodWithName(
                      food: food.for_mass(
                        double.tryParse(quantityController.text) ?? 0,
                      ),
                      name: selectedFoodId!,
                    ),
                  );
                },
          child: Text("OK"),
        ),
      ],
    );
  }
}
