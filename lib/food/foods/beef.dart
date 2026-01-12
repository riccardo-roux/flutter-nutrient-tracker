import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

//https://ciqual.anses.fr/#/aliments/6254/beef-minced-steak-15%-fat-raw

Food getRaw85PercentLeanGroundBeef(bool? isMale) {
  return Food(
    mass: 100,
    additional_units: null,
    price: Interval.exact(1.1),
    water: Interval(64.1, 66.8),
    total_kcal: Interval.exact(215),
    salt: Interval(0.09, 0.12),
    choline: null,
    oxalates: Interval.zero(),
    vitamins: Vitamins(
      b1: Quantity.exact_value(0.042, null, -3),
      b2: Quantity.exact_value(0.15, null, -3),
      b3: Quantity(Interval.withPowerOfTen(3.9, 4.5, -3), null),
      b5: Quantity.defaultAbsorptionExact(0.55, .b5, -3),
      b6: Quantity(Interval.withPowerOfTen(0.19, 0.22, -3), null),
      b7: null,
      b12: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(1.78, 2.08, -6),
        .b12,
      ),
      folate: Quantity.defaultAbsorptionExact(6, .animalFolate, -6),
      a: VitaminA(Interval.exact(4, -6)),
      c: Quantity.exact_value(0, null),
      d: Quantity.defaultAbsorptionExact(0.1, .d3, -6),
      e: Quantity.defaultAbsorptionExact(0.17, .e, -3),
      k: Quantity.add(
        Quantity.defaultAbsorptionExact(1.3, .k1, -6),
        Quantity.defaultAbsorptionExact(7.4, .animalK2, -6),
      ),
    ),
    minerals: Minerals(
      calcium: Quantity.defaultAbsorptionExact(15, .animalCalcium, -3),
      chromium: null,
      copper: Quantity.defaultAbsorptionExact(0.067, .animalCopper, -3),
      iron: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(2.51, 2.81, -3),
        .hemeIron,
      ),
      iodine: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0.6, 6.8, -6),
        .animalIodine,
      ),
      magnesium: Quantity.defaultAbsorptionExact(18, .animalMagnesium, -3),
      manganese: Quantity.exact_value(0.01, null, -3),
      phosphorus: Quantity.defaultAbsorptionExact(171, .animalPhosphorus, -3),
      potassium: Quantity.exact_value(295, null, -3),
      selenium: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(6.03, 8.33, -6),
        .animalSelenium,
      ),
      sodium: Quantity(Interval.withPowerOfTen(37.8, 47.2, -3), null),
      zinc: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(4.08, 5.76, -3),
        .animalZinc,
      ),
    ),
    carbs: Carbs(
      fibers: Interval.exact(0),
      net: Interval.exact(0.47),
      starch: Interval.exact(0),
      sugars: Sugars.zero(),
    ),
    lipids: Lipids(
      cholesterol: Interval.exact(68, -3),
      total: Interval(12.6, 16.2),
      monounsaturated: Interval(5.96, 7.75),
      polyunsaturated: Interval(0.37, 0.59),
      omega3: Omega3(
        EPA_equivalent: Interval.exact(0.002),
        DHA_equivalent: Interval.exact(0.001),
      ).addALA(Interval(0.042, 0.09), isMale),
      omega6: Interval(0.14 + 0.014, 0.22 + 0.034),
      saturated: Interval(5.57, 7.61),
      trans: null,
    ),
    proteins: Proteins(total: Quantity(Interval(19.8, 20.5), null)),
  );
}
