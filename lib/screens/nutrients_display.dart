import 'package:flutter/material.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';
import 'package:flutter_nutrient_tracker/screens/macronutrients_circle.dart';

class NutrientsDisplay extends StatefulWidget {
  const NutrientsDisplay({
    super.key,
    required this.food,

    ///in grams
    required this.quantity,
  });

  final Food food;
  final double quantity;

  @override
  State<NutrientsDisplay> createState() => _NutrientsDisplayState();
}

class _NutrientsDisplayState extends State<NutrientsDisplay> {
  @override
  Widget build(BuildContext context) {
    final protein_kcal =
        (widget.food.proteins.get_kcal(widget.quantity) ?? Quantity.exact(0))
            .average();
    final net_carbs_kcal =
        (widget.food.carbs.get_kcal(widget.quantity) ?? Quantity.exact(0))
            .average();
    final fat_kcal =
        (widget.food.lipids.get_kcal(widget.quantity) ?? Quantity.exact(0))
            .average();
    final total_average_kcal = protein_kcal + net_carbs_kcal + fat_kcal;

    return MacronutrientsCircle(
      proteinProportion: protein_kcal / total_average_kcal,
      netCarbsProportion: net_carbs_kcal / total_average_kcal,
      fatProportion: fat_kcal / total_average_kcal,
    );
  }
}
