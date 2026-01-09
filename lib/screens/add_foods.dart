import 'package:flutter/material.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/foods/foods.dart';
import 'package:flutter_nutrient_tracker/components/nutrients_display.dart';

class AddFoodsScreen extends StatefulWidget {
  const AddFoodsScreen({super.key, required this.addFood});

  final void Function(FoodWithName food) addFood;

  @override
  State<AddFoodsScreen> createState() => _AddFoodsScreenState();
}

class _AddFoodsScreenState extends State<AddFoodsScreen> {
  String? selectedFoodId;

  TextEditingController quantityController = TextEditingController(text: "12");

  @override
  void initState() {
    quantityController.addListener(() {
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Add food"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              itemCount: foods.length + 3,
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
                  return Row(
                    spacing: 5,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: quantityController,
                          decoration: InputDecoration(hint: Text("Quantity")),
                        ),
                      ),
                      Text("g"),
                    ],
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

                if (index == foods.length + 2) {
                  return TextButton(
                    onPressed: selectedFoodId == null
                        ? null
                        : () {
                            final food = foods[selectedFoodId];

                            if (food == null) return;

                            widget.addFood(
                              FoodWithName(
                                food: food.for_mass(
                                  double.tryParse(quantityController.text) ?? 0,
                                ),
                                name: selectedFoodId!,
                              ),
                            );

                            Navigator.pop(context);
                          },
                    child: Text("OK"),
                  );
                }

                return null;
              },
            ),
          ],
        ),
      ),
    );
  }
}
