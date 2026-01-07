import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

///EACH VALUE IS IN GRAMS, FOR 1 KG OF FOOD
class Food {
  Food({
    this.price,
    required this.total_kcal,
    required this.vitamins,
    required this.minerals,
    required this.carbs,
    required this.lipids,
    required this.proteins,
  });

  Quantity? get_kcal(double grams) {
    if (total_kcal != null) {
      return total_kcal;
    }

    final carbs_kcal = carbs.get_kcal(grams);
    if (carbs_kcal == null) return null;

    final lipids_kcal = lipids.get_kcal(grams);
    if (lipids_kcal == null) return null;

    final proteins_kcal = proteins.get_kcal(grams);
    if (proteins_kcal == null) return null;

    return carbs_kcal.add(lipids_kcal).add(proteins_kcal);
  }

  ///In €
  Quantity? price;

  ///If this is set, it is preferred over the calculation using
  Quantity? total_kcal;
  Vitamins vitamins;
  Minerals minerals;
  Carbs carbs;
  Lipids lipids;
  Proteins proteins;
}

class FoodWithQuantity {
  FoodWithQuantity({
    required this.food,
    required this.quantity,
    required this.name,
  });

  final Food food;
  final int quantity;
  final String name;
}
