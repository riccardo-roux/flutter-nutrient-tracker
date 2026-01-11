import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_nutrient_tracker/components/interval_widget.dart';
import 'package:flutter_nutrient_tracker/components/quantity_widget.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/components/macronutrients_circle.dart';
import 'package:flutter_nutrient_tracker/food/rdi.dart';

class NutrientsDisplay extends StatefulWidget {
  const NutrientsDisplay({super.key, required this.food, required this.rdi});

  final Food food;

  final RDI? rdi;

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

    final rdi = widget.rdi?.getRDI();

    return Column(
      children: [
        if (total_average_kcal != null)
          MacronutrientsCircle(
            proteinProportion: protein_kcal!.average() / total_average_kcal,
            netCarbsProportion: net_carbs_kcal!.average() / total_average_kcal,
            fatProportion: fat_kcal!.average() / total_average_kcal,
          ),
        Text("${widget.food.mass}g"),
        IntervalWidget(interval: widget.food.price, unit: "€"),
        IntervalWidget(
          name: "Water",
          interval: widget.food.water,
          unit: "g",
          rdiTarget: rdi?.water,
        ),
        IntervalWidget(interval: widget.food.total_kcal, unit: "kcal"),
        IntervalWidget(name: "Salt", interval: widget.food.salt, unit: "g"),
        QuantityWidget(
          name: "Choline",
          quantity: widget.food.choline,
          unit: "g",
          rdiTarget: rdi?.choline,
        ),
        IntervalWidget(
          name: "Oxalates",
          interval: widget.food.oxalates,
          unit: "g",
          rdiTarget: rdi?.oxalates,
        ),

        widget.food.vitamins.getWidget(context, rdi?.vitamins),
        widget.food.minerals.getWidget(context, rdi?.minerals),
        widget.food.carbs.getWidget(context, rdi?.carbs),
        widget.food.lipids.getWidget(context, rdi?.lipids),
        widget.food.proteins.getWidget(context, rdi?.proteins),
      ],
    );
  }
}
