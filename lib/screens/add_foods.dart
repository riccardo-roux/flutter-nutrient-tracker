import 'package:flutter/material.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/foods/foods.dart';
import 'package:flutter_nutrient_tracker/components/nutrients_display.dart';
import 'package:flutter_nutrient_tracker/food/rdi.dart';
import 'package:flutter_nutrient_tracker/food/units.dart';

class AddFoodsScreen extends StatefulWidget {
  const AddFoodsScreen({
    super.key,
    required this.addFood,
    this.oldFoodName,
    this.oldFoodQuantity,
    this.oldFoodPreferredUnit,
    this.rdi,
  });

  final void Function(FoodWithName food) addFood;

  final String? oldFoodName;
  final double? oldFoodQuantity;
  final String? oldFoodPreferredUnit;
  final RDI? rdi;

  @override
  State<AddFoodsScreen> createState() => _AddFoodsScreenState();
}

class _AddFoodsScreenState extends State<AddFoodsScreen> {
  String? selectedFoodId;

  TextEditingController quantityController = TextEditingController();

  String selectedUnit = "g";

  Map<String, Food> getFoodsSub() {
    return getFoods(widget.rdi?.genderData == .male);
  }

  Map<String, double> getUnitsSub() {
    final foods = getFoodsSub();

    return getUnits(foods[selectedFoodId]?.additional_units);
  }

  @override
  void initState() {
    setState(() {
      if (widget.oldFoodPreferredUnit != null) {
        selectedUnit = widget.oldFoodPreferredUnit!;
      }

      selectedFoodId = widget.oldFoodName;
      if (widget.oldFoodQuantity != null) {
        final units = getUnitsSub();
        final coef = units[selectedUnit];
        if (coef == null) {
          selectedUnit = "g";
          quantityController.text = widget.oldFoodQuantity.toString();
        } else {
          quantityController.text = (widget.oldFoodQuantity! / coef).toString();
        }
      }
    });
    quantityController.addListener(() {
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final foods = getFoodsSub();

    final units = getUnitsSub();

    final currentUnitCoef = units[selectedUnit]!;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Add food"),
      ),
      //TODO improve that
      body: ListView.builder(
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
              child: Container(
                padding: EdgeInsets.all(10),
                color: selectedFoodId == item.key ? Colors.blue : null,
                child: Column(
                  children: [
                    Text(
                      item.key,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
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
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                ),
                DropdownButton<String>(
                  items: units.entries.map((entry) {
                    return DropdownMenuItem<String>(
                      value: entry.key,
                      child: Text(entry.key),
                    );
                  }).toList(),
                  value: selectedUnit,
                  onChanged: (new_value) {
                    if (new_value == null) return;

                    setState(() {
                      selectedUnit = new_value;
                    });
                  },
                ),
              ],
            );
          }

          if (index == foods.length + 1) {
            if (selectedFoodId != null) {
              return NutrientsDisplay(
                food: foods[selectedFoodId]!.for_mass(
                  (double.tryParse(quantityController.text) ?? 0) *
                      currentUnitCoef,
                ),
                rdi: widget.rdi,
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
                            (double.tryParse(quantityController.text) ?? 0) *
                                currentUnitCoef,
                          ),
                          name: selectedFoodId!,
                          preferredUnit: selectedUnit,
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
    );
  }
}
