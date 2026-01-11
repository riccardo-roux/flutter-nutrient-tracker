import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

Food getExtraVirginOliveOil(bool? isMale) {
  return Food(
    mass: 100,
    additional_units: null,
    price: Interval.exact(0.9),
    water: Interval.exact(0.1),
    total_kcal: Interval.exact(899),
    salt: Interval(0, 0.013),
    choline: null,
    oxalates: Interval.zero(),
    vitamins: Vitamins(
      b1: Quantity.zero(),
      b2: Quantity.zero(),
      b3: Quantity.zero(),
      b5: Quantity.zero(),
      b6: Quantity.zero(),
      b7: null,
      b12: Quantity.zero(),
      folate: Quantity.zero(),
      a: VitaminA.betaCarotene(Interval.exact(210, -6)),
      c: Quantity.zero(),
      d: Quantity.defaultAbsorption(Interval.withPowerOfTen(0, 0.25, -6), .d2),
      e: Quantity.defaultAbsorptionExact(22.3, .e, -3),
      k: Quantity.defaultAbsorptionExact(58.1, .k1, -6),
    ),
    minerals: Minerals(
      calcium: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 0.2, -3),
        .plantCalcium,
      ),
      chromium: null,
      copper: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 0.01, -3),
        .plantCopper,
      ),
      iron: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 0.05, -3),
        .nonHemeIron,
      ),
      iodine: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 20, -6),
        .plantIodine,
      ),
      magnesium: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 0.05, -3),
        .plantMagnesium,
      ),
      manganese: Quantity(Interval.withPowerOfTen(0, 0.01, -3), null),
      phosphorus: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 0.3, -3),
        .plantPhosphorus,
      ),
      potassium: Quantity(Interval.withPowerOfTen(0, 0.3, -3), null),
      selenium: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 20, -6),
        .plantSelenium,
      ),
      sodium: Quantity(Interval.withPowerOfTen(0, 5, -3), null),
      zinc: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 0.05, -3),
        .plantZinc,
      ),
    ),
    carbs: Carbs(
      fibers: Interval.zero(),
      net: Interval.zero(),
      starch: Interval.zero(),
      sugars: Sugars.zero(),
    ),
    lipids: Lipids(
      cholesterol: Interval.zero(),
      total: Interval.exact(99.9),
      monounsaturated: Interval.exact(73.1),
      polyunsaturated: Interval.exact(7.17),
      omega3: Omega3(
        EPA_equivalent: Interval(0, 0.01),
        DHA_equivalent: Interval(0, 0.01),
      ).addALA(Interval.exact(0.65), isMale),
      omega6: Interval(6.52, 6.52 + 0.01),
      saturated: Interval.exact(15.2),
      trans: null,
    ),
    proteins: Proteins(total: Quantity.exact_value(0.25, null)),
  );
}
