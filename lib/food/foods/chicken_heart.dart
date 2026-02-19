import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

//https://ciqual.anses.fr/#/aliments/40054/heart-chicken-raw

Food getRawChickenHeart(bool? isMale) {
  return Food(
    mass: 100,
    additional_units: null,
    price: null,
    water: Interval.exact(73.6),
    total_kcal: Interval.exact(149),
    salt: Interval.exact(0.19),
    choline: null,
    oxalates: Interval.zero(),
    vitamins: Vitamins(
      b1: Quantity.exact_value(0.15, null, -3),
      b2: Quantity.exact_value(0.73, null, -3),
      b3: Quantity.exact_value(4.88, null, -3),
      b5: Quantity.defaultAbsorptionExact(2.56, .b5, -3),
      b6: Quantity.exact_value(0.36, null, -3),
      b7: null,
      b12: Quantity.defaultAbsorptionExact(7.29, .b12, -6),
      folate: Quantity.defaultAbsorptionExact(72, .animalFolate, -6),
      a: VitaminA(Interval.exact(9, -6)),
      c: Quantity.exact_value(3.2, null, -3),
      d: null,
      e: null,
      k: null,
    ),
    minerals: Minerals(
      calcium: Quantity.defaultAbsorptionExact(12, .animalCalcium, -3),
      chromium: null,
      copper: Quantity.defaultAbsorptionExact(0.35, .animalCopper, -3),
      iron: Quantity.defaultAbsorptionExact(5.96, .hemeIron, -3),
      iodine: null,
      magnesium: Quantity.defaultAbsorptionExact(15, .animalMagnesium, -3),
      manganese: Quantity.exact_value(0.089, null, -3),
      phosphorus: Quantity.defaultAbsorptionExact(177, .animalPhosphorus, -3),
      potassium: Quantity.exact_value(176, null, -3),
      selenium: null,
      sodium: Quantity.exact_value(74, null, -3),
      zinc: Quantity.defaultAbsorptionExact(6.59, .animalZinc, -3),
    ),
    carbs: Carbs(
      fibers: Interval.zero(),
      net: Interval.exact(0.71),
      starch: Interval.zero(),
      sugars: Sugars.zero(), //TODO not sure
    ),
    lipids: Lipids(
      cholesterol: Interval.exact(136, -3),
      total: Interval.exact(9.33),
      monounsaturated: Interval.exact(2.37),
      polyunsaturated: Interval.exact(2.71),
      omega3: Omega3().addALA(Interval.exact(0.07), isMale),
      omega6: Interval.exact(1.91 + 0.72),
      saturated: Interval.exact(2.66),
      trans: null,
    ),
    proteins: Proteins(total: Quantity.exact_value(15.6, null)),
  );
}
