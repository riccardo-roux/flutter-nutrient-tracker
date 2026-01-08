import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/screens/macronutrients_circle.dart';

class NutrientsDisplay extends StatefulWidget {
  const NutrientsDisplay({super.key, required this.food});

  final Food food;

  @override
  State<NutrientsDisplay> createState() => _NutrientsDisplayState();
}

class _NutrientsDisplayState extends State<NutrientsDisplay> {
  @override
  Widget build(BuildContext context) {
    final protein_kcal = widget.food.proteins.get_kcal();
    final net_carbs_kcal = widget.food.carbs.get_kcal();
    final fat_kcal = widget.food.lipids.get_kcal();

    final total_average_kcal =
        protein_kcal != null && net_carbs_kcal != null && fat_kcal != null
        ? protein_kcal.average() + net_carbs_kcal.average() + fat_kcal.average()
        : null;

    return Column(
      children: [
        if (total_average_kcal != null)
          MacronutrientsCircle(
            proteinProportion: protein_kcal!.average() / total_average_kcal,
            netCarbsProportion: net_carbs_kcal!.average() / total_average_kcal,
            fatProportion: fat_kcal!.average() / total_average_kcal,
          ),
        Text("${widget.food.mass}g"),
        if (widget.food.price != null)
          Text("${widget.food.price!.toString()}€"),
        if (widget.food.water != null)
          Text("Water : ${widget.food.water!.toString()} g"),
        if (widget.food.total_kcal != null)
          Text("${widget.food.total_kcal.toString()} kcal"),
        if (widget.food.salt != null) Text("Salt : ${widget.food.salt}g"),
      ],
    );
  }
}
