import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

//https://ciqual.anses.fr/#/aliments/20204/broccoli-frozen-raw

Food getFrozenBroccoli(bool? isMale) {
  return Food(
    mass: 100,
    additional_units: null,
    price: Interval.exact(0.17),
    water: Interval.exact(90.6),
    total_kcal: Interval.exact(26.4),
    salt: Interval(0.043, 0.05),
    choline: null,
    oxalates: Interval.withPowerOfTen(2, 5, -3),
    vitamins: Vitamins(
      b1: Quantity.exact_value(0.072, null, -3),
      b2: Quantity.exact_value(0.11, null, -3),
      b3: Quantity.exact_value(0.46, null, -3),
      b5: Quantity.defaultAbsorptionExact(0.24, .b5, -3),
      b6: Quantity.exact_value(0.18, null, -3),
      b7: null,
      b12: Quantity.zero(),
      folate: Quantity.defaultAbsorptionExact(94, .plantFolate, -6),
      a: VitaminA.betaCarotene(Interval.exact(675, -6)),
      c: Quantity.defaultAbsorptionExact(68.3, .c, -3),
      d: Quantity.zero(),
      e: Quantity.defaultAbsorptionExact(1.35, .e, -3),
      k: Quantity.defaultAbsorptionExact(101, .k1, -6),
    ),
    minerals: Minerals(
      calcium: Quantity.defaultAbsorptionExact(41, .plantCalcium, -3),
      chromium: null,
      copper: Quantity.defaultAbsorptionExact(0.036, .plantCopper, -3),
      iron: Quantity.defaultAbsorptionExact(0.72, .nonHemeIron, -3),
      iodine: null,
      magnesium: Quantity.defaultAbsorptionExact(16, .plantMagnesium, -3),
      manganese: Quantity.exact_value(0.26, null, -3),
      phosphorus: Quantity.defaultAbsorptionExact(59, .plantPhosphorus, -3),
      potassium: Quantity.exact_value(250, null, -3),
      selenium: Quantity.defaultAbsorptionExact(2.8, .plantSelenium, -6),
      sodium: Quantity(Interval.withPowerOfTen(17, 20, -3), null),
      zinc: Quantity.defaultAbsorptionExact(0.34, .plantZinc, -3),
    ),
    carbs: Carbs(
      fibers: Interval(2.5, 3),
      net: Interval.exact(1.5),
      starch: Interval.zero(),
      sugars: Sugars(
        total: Interval(1, 1.47),
        fructose: Interval(0.52, 0.9),
        galactose: null,
        glucose: Interval(0.49, 0.8),
        lactose: null,
        maltose: Interval(0, 0.3),
        sucrose: Interval(0.23, 0.5),
      ),
    ),
    lipids: Lipids(
      cholesterol: Interval.zero(),
      total: Interval(0.34, 0.5),
      monounsaturated: Interval.exact(0.024),
      polyunsaturated: Interval.exact(0.16),
      omega3: Omega3().addALA(Interval.exact(0.005), isMale),
      omega6: Interval.exact(0.001),
      saturated: Interval(0.052, 0.1),
      trans: null,
    ),
    proteins: Proteins(total: Quantity(Interval(2.5, 3.06), null)),
  );
}
