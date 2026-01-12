import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

//https://ciqual.anses.fr/#/aliments/16400/butter-80%-fat-minimum-unsalted

Food getUnsalted80PercentFatButter(bool? isMale) {
  return Food(
    mass: 100,
    additional_units: null,
    price: Interval.exact(1.5),
    water: Interval.exact(15.4),
    total_kcal: Interval.exact(753),
    salt: Interval.exact(0.035),
    choline: null,
    oxalates: Interval.zero(),
    vitamins: Vitamins(
      b1: Quantity(Interval.withPowerOfTen(0, 0.02, -3), null),
      b2: Quantity.exact_value(0.03, null, -3),
      b3: Quantity(Interval.withPowerOfTen(0, 0.2, -3), null),
      b5: Quantity.defaultAbsorptionExact(0.09, .b5, -3),
      b6: Quantity(Interval.withPowerOfTen(0, 0.04, -3), null),
      b7: null,
      b12: Quantity.defaultAbsorptionExact(0.1, .b12, -6),
      folate: Quantity.defaultAbsorptionExact(0.85, .animalFolate, -6),
      a: VitaminA(
        Interval.exact(900, -6),
      ).addBetaCarotene(Interval.exact(329, -6)),
      c: Quantity.exact_value(0, null),
      d: Quantity.add(
        Quantity.defaultAbsorption(Interval.withPowerOfTen(0, 0.5, -6), .d2),
        Quantity.defaultAbsorption(Interval.withPowerOfTen(0, 0.5, -6), .d3),
      ),
      e: Quantity.defaultAbsorptionExact(2.04, .e, -3),
      k: Quantity.add(
        Quantity.defaultAbsorptionExact(5.7, .k1, -6),
        Quantity.defaultAbsorption(
          Interval.withPowerOfTen(13.5, 15.9, -6),
          .animalK2,
        ),
      ),
    ),
    minerals: Minerals(
      calcium: Quantity.defaultAbsorptionExact(19.8, .animalCalcium, -3),
      chromium: null,
      copper: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 0.04, -3),
        .animalCopper,
      ),
      iron: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 0.5, -3),
        .nonHemeIron,
      ),
      iodine: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 13, -6),
        .animalIodine,
      ),
      magnesium: Quantity.defaultAbsorptionExact(2.63, .animalMagnesium, -3),
      manganese: Quantity(Interval.withPowerOfTen(0, 0.04, -3), null),
      phosphorus: Quantity.defaultAbsorptionExact(23.8, .animalPhosphorus, -3),
      potassium: Quantity.exact_value(36.1, null, -3),
      selenium: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 2, -6),
        .animalSelenium,
      ),
      sodium: Quantity.exact_value(14, null, -3),
      zinc: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 1, -3),
        .animalZinc,
      ),
    ),
    carbs: Carbs(
      fibers: Interval.exact(0),
      net: Interval.exact(0.71),
      starch: Interval.exact(0),
      sugars: Sugars.zero()..lactose = Interval.exact(0.71),
    ),
    lipids: Lipids(
      cholesterol: Interval.exact(235, -3),
      total: Interval.exact(83),
      monounsaturated: Interval.exact(19),
      polyunsaturated: Interval.exact(1.82),
      omega3: Omega3(
        EPA_equivalent: Interval(0, 0.043),
        DHA_equivalent: Interval(0, 0.043),
      ).addALA(Interval.exact(0.35), isMale),
      omega6: Interval.exact(1.24 + 0.095),
      saturated: Interval.exact(60),
      trans: null,
    ),
    proteins: Proteins(total: Quantity.exact_value(0.64, null)),
  );
}
