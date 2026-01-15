import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

//https://ciqual.anses.fr/#/aliments/13150/blackberry-frozen-raw

Food getFrozenBlackberry(bool? isMale) {
  return Food(
    mass: 100,
    additional_units: null,
    price: null,
    water: Interval.exact(82.2),
    total_kcal: Interval.exact(64),
    salt: Interval.exact(0.0025),
    choline: null,
    oxalates: Interval.exact(11, -3),
    vitamins: Vitamins(
      b1: Quantity.exact_value(0.029, null, -3),
      b2: Quantity.exact_value(0.046, null, -3),
      b3: Quantity.exact_value(1.21, null, -3),
      b5: Quantity.defaultAbsorptionExact(0.15, .b5, -3),
      b6: Quantity.exact_value(0.061, null, -3),
      b7: null,
      b12: Quantity.zero(),
      folate: Quantity.defaultAbsorptionExact(34, .plantFolate, -6),
      a: VitaminA.betaCarotene(Interval.exact(68, -6)),
      c: Quantity.defaultAbsorptionExact(3.1, .c, -3),
      d: Quantity.zero(),
      e: Quantity.defaultAbsorptionExact(1.17, .e, -3),
      k: Quantity.defaultAbsorptionExact(19.8, .k1, -6),
    ),
    minerals: Minerals(
      calcium: Quantity.defaultAbsorptionExact(29, .plantCalcium, -3),
      chromium: null,
      copper: Quantity.defaultAbsorptionExact(0.12, .plantCopper, -3),
      iron: Quantity.defaultAbsorptionExact(0.8, .nonHemeIron, -3),
      iodine: null,
      magnesium: Quantity.defaultAbsorptionExact(22, .plantMagnesium, -3),
      manganese: Quantity.exact_value(1.22, null, -3),
      phosphorus: Quantity.defaultAbsorptionExact(30, .plantPhosphorus, -3),
      potassium: Quantity.exact_value(140, null, -3),
      selenium: null,
      sodium: Quantity.exact_value(1, null, -3),
      zinc: Quantity.defaultAbsorptionExact(0.25, .plantZinc, -3),
    ),
    carbs: Carbs(
      fibers: Interval.exact(5),
      net: Interval(8.5, 10.7),
      starch: null,
      sugars: Sugars(total: Interval.exact(6.8)),
    ),
    lipids: Lipids(
      cholesterol: Interval.zero(),
      total: Interval.exact(0.43),
      monounsaturated: Interval.exact(0.041),
      polyunsaturated: Interval.exact(0.25),
      omega3: Omega3(),
      omega6: null,
      saturated: Interval.exact(0.015),
      trans: null,
    ),
    proteins: Proteins(total: Quantity.exact_value(1.18, null)),
  );
}
