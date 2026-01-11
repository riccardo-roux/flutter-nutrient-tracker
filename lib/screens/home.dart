import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/foods/foods.dart';
import 'package:flutter_nutrient_tracker/food/rdi.dart';
import 'package:flutter_nutrient_tracker/food/units.dart';
import 'package:flutter_nutrient_tracker/screens/add_foods.dart';
import 'package:flutter_nutrient_tracker/components/nutrients_display.dart';
import 'package:flutter_nutrient_tracker/screens/set_rdi.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<FoodWithName> addedFoods = List.empty(growable: true);
  RDI? rdi;

  @override
  Widget build(BuildContext context) {
    final foods = getFoods(rdi?.genderData == .male);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Nutrient tracking app"),
        actions: [
          IconButton(
            onPressed: () {
              final content = jsonEncode(
                addedFoods
                    .map(
                      (food) => {
                        "name": food.name,
                        "quantity": food.food.mass,
                        "preferred_unit": food.preferredUnit,
                      },
                    )
                    .toList(),
              );
              Clipboard.setData(ClipboardData(text: content));

              ScaffoldMessenger.of(context).clearSnackBars();

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Day copied to clipboard !")),
              );
            },
            icon: Icon(Icons.copy),
          ),

          IconButton(
            onPressed: () async {
              final raw_json = await Clipboard.getData("text/plain");

              if (raw_json == null) return;
              if (raw_json.text == null) return;

              final List<dynamic> parsed = jsonDecode(raw_json.text!);

              for (int i = 0; i < parsed.length; i++) {
                final element = parsed[i];
                final String food_name = element["name"];
                final double quantity = element["quantity"];
                final String preferredUnit = element["preferred_unit"] ?? "g";

                final food = foods[food_name];
                if (food == null) continue; //TODO perhaps improve that

                addedFoods.add(
                  FoodWithName(
                    food: food.for_mass(quantity),
                    name: food_name,
                    preferredUnit: preferredUnit,
                  ),
                );
              }

              ScaffoldMessenger.of(context).clearSnackBars();

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Day pasted from clipboard !")),
              );

              setState(() {});
            },
            icon: Icon(Icons.paste),
          ),

          IconButton(
            onPressed: () {
              setState(() {
                addedFoods.clear();
              });
            },
            icon: Icon(Icons.delete, color: Colors.red),
          ),

          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SetRDIScreen(
                    setNewRDI: (newRDI) => setState(() {
                      rdi = newRDI;
                    }),
                    oldRDI: rdi,
                  ),
                ),
              );
            },
            icon: Icon(Icons.my_location_sharp),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: addedFoods.length + 1,
        itemBuilder: (context, index) {
          if (index == addedFoods.length) {
            Food total = Food.zero();

            for (int i = 0; i < addedFoods.length; i++) {
              total = total.add(addedFoods[i].food);
            }

            return Container(
              margin: EdgeInsets.only(top: 10),
              child: NutrientsDisplay(food: total, rdi: rdi),
            );
          }

          final foodName = addedFoods[index].name;
          final foodData = addedFoods[index].food;
          String preferredUnit = addedFoods[index].preferredUnit;
          double? preferredUnitCoef = getUnits(
            foodData.additional_units,
          )[preferredUnit];

          if (preferredUnitCoef == null) {
            preferredUnit = "g";
            preferredUnitCoef = 1;
          }

          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddFoodsScreen(
                  addFood: (food) {
                    setState(() {
                      addedFoods[index] = food;
                    });
                  },
                  oldFoodName: foodName,
                  oldFoodQuantity: foodData.mass,
                  oldFoodPreferredUnit: preferredUnit,
                  rdi: rdi,
                ),
              ),
            ),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Text(
                            foodName,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "${foodData.mass / preferredUnitCoef} $preferredUnit",
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () =>
                            setState(() => addedFoods.removeAt(index)),
                        icon: Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),

                  Divider(),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddFoodsScreen(
                addFood: (food) {
                  setState(() {
                    addedFoods.add(food);
                  });
                },
                rdi: rdi,
              ),
            ),
          );
        },
      ),
    );
  }
}
