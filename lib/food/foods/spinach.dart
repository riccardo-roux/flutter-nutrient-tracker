import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

Food getRawFrozenSpinach(bool? isMale) {
  return Food(
    mass: 100,
    additional_units: null,
    price: null,
    water: Interval(89.5, 90.9),
    total_kcal: Interval.exact(28),
    salt: Interval(0.063, 0.19),
    choline: null,
    //can be reduce to up to 50-60% by cooking it in lots of water
    oxalates: Interval.withPowerOfTen(750, 800, -3),
    vitamins: Vitamins(
      b1: Quantity(Interval.withPowerOfTen(0.073, 0.11, -3), null),
      b2: Quantity(Interval.withPowerOfTen(0.14, 0.23, -3), null),
      b3: Quantity(Interval.withPowerOfTen(0.46, 0.57, -3), null),
      b5: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0.075, 0.12, -3),
        .b5,
      ),
      b6: Quantity(Interval.withPowerOfTen(0.16, 0.19, -3), null),
      b7: null,
      b12: Quantity.zero(),
      folate: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(130, 218, -6),
        .plantFolate,
      ),
      a: VitaminA.betaCarotene(Interval.exact(7040, -6)),
      c: Quantity.defaultAbsorption(Interval.withPowerOfTen(5, 25, -3), .c),
      d: Quantity.zero(),
      e: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(2.88, 2.92, -3),
        .e,
      ),
      k: Quantity.defaultAbsorption(Interval.withPowerOfTen(293, 441, -6), .k1),
    ),
    minerals: Minerals(
      calcium: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(94, 155, -3),
        .plantCalcium,
      ),
      chromium: null,
      copper: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0.12, 0.16, -3),
        .plantCopper,
      ),
      iron: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(1.63, 2.03, -3),
        .nonHemeIron,
      ),
      iodine: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(1.9, 5.8, -6),
        .plantIodine,
      ),
      magnesium: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(66, 85, -3),
        .plantMagnesium,
      ),
      manganese: Quantity(Interval.withPowerOfTen(0.59, 0.77, -3), null),
      phosphorus: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(45, 52, -3),
        .plantPhosphorus,
      ),
      potassium: Quantity(Interval.withPowerOfTen(292, 372, -3), null),
      selenium: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0, 0.7, -6),
        .plantSelenium,
      ),
      sodium: Quantity(Interval.withPowerOfTen(56, 74, -3), null),
      zinc: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(0.45, 0.75, -3),
        .plantZinc,
      ),
    ),
    carbs: Carbs(
      fibers: Interval(2.2, 3.2),
      net: Interval.exact(1),
      starch: Interval.zero(),
      sugars: Sugars(
        total: Interval(0.6, 1),
        fructose: Interval(0, 0.3),
        galactose: Interval.zero(),
        glucose: Interval(0.15, 0.29),
        lactose: Interval.zero(),
        maltose: Interval.zero(),
        sucrose: Interval(0.15, 0.29),
      ),
    ),

    lipids: Lipids(
      cholesterol: Interval.zero(),
      total: Interval.exact(0.54),
      monounsaturated: Interval(0, 0.019),
      polyunsaturated: Interval.exact(0.082),
      omega3: Omega3().addALA(Interval(0, 0.26), isMale),
      omega6: Interval(0, 0.055),
      saturated: Interval.exact(0.041),
      trans: null,
    ),

    proteins: Proteins(total: Quantity(Interval(3, 3.94), null)),
  );
}
