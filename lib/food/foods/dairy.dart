import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

//https://ciqual.anses.fr/#/aliments/19860/yogurt-greek-style-plain

Food getPlainGreekYogourt(bool? isMale) {
  return Food(
    mass: 100,
    additional_units: null,
    price: null,
    water: Interval.exact(83.5),
    total_kcal: Interval.exact(103),
    salt: Interval.exact(0.008),
    choline: null,
    oxalates: Interval.zero(),
    vitamins: Vitamins(
      b1: Quantity.exact_value(0.02, null, -3),
      b2: Quantity.exact_value(0.18, null, -3),
      b3: Quantity(Interval.withPowerOfTen(0, 0.1, -3), null),
      b5: Quantity.defaultAbsorptionExact(0.34, .b5, -3),
      b6: Quantity.exact_value(0.03, null, -3),
      b7: null,
      b12: Quantity.defaultAbsorptionExact(0.13, .b12, -6),
      folate: Quantity.defaultAbsorptionExact(6.1, .animalFolate, -6),
      a: VitaminA(Interval.exact(74.5, -6)),
      c: Quantity.defaultAbsorption(Interval.withPowerOfTen(0, 2, -3), .c),
      d: Quantity.defaultAbsorption(Interval.withPowerOfTen(0, 0.4, -6), .d3),
      e: Quantity.defaultAbsorption(Interval.withPowerOfTen(0, 0.1, -3), .e),
      k: null,
    ),

    minerals: Minerals(
      calcium: Quantity.defaultAbsorptionExact(116, .animalCalcium, -3),
      chromium: null,
      copper: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 0.02, -3),
        .animalCopper,
      ),
      iron: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 0.25, -3),
        .nonHemeIron,
      ),
      iodine: Quantity.defaultAbsorptionExact(20.7, .animalIodine, -6),
      magnesium: Quantity.defaultAbsorptionExact(10.1, .animalMagnesium, -3),
      manganese: Quantity(Interval.withPowerOfTen(0, 0.02, -3), null),
      phosphorus: Quantity.defaultAbsorptionExact(82.6, .animalPhosphorus, -3),
      potassium: Quantity.exact_value(143, null, -3),
      selenium: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 2, -6),
        .animalSelenium,
      ),
      sodium: Quantity.exact_value(32, null, -3),
      zinc: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 0.5, -3),
        .animalZinc,
      ),
    ),
    carbs: Carbs(
      fibers: Interval.zero(),
      net: Interval.exact(3.73),
      starch: Interval.zero(),
      sugars: Sugars(
        total: Interval.exact(3.11),
        fructose: Interval(0, 0.08),
        galactose: null,
        glucose: Interval(0, 0.08),
        lactose: Interval.exact(2.95),
        maltose: Interval(0, 0.08),
        sucrose: Interval(0, 0.08),
      ),
    ),
    lipids: Lipids(
      cholesterol: Interval.exact(14.1, -3),
      total: Interval.exact(8.16),
      monounsaturated: Interval.exact(1.62),
      polyunsaturated: Interval.exact(0.16),
      omega3: Omega3(
        EPA_equivalent: Interval(0, 0.005),
        DHA_equivalent: Interval(0, 0.005),
      ).addALA(Interval.exact(0.025), isMale),
      omega6: Interval.exact(0.12 + 0.008),
      saturated: Interval.exact(5.26),
      trans: null,
    ),
    proteins: Proteins(total: Quantity.exact_value(3.02, null)),
  );
}
