import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

//https://ciqual.anses.fr/#/aliments/22000/egg-raw

const double EGG_MASS_IN_G = 44;
const Interval EGG_PRICE = Interval(0.2, 0.3);

///The will_be_cooked argument only affects the absorption here
Food getChickenEgg(bool will_be_cooked, bool? isMale) {
  return Food(
    mass: 100,
    additional_units: {
      "small": 38,
      "medium": 44,
      "large": 50,
      "unknown size": 50,
      "extra large": 56,
      "cup": 245,
    },
    price: Interval.times_scalar(EGG_PRICE, 100 / EGG_MASS_IN_G),
    water: Interval.exact(76.3, 0),
    total_kcal: Interval.exact(140, 0),
    choline: Quantity.exact_value(293.8, null, -3),
    salt: Interval(0.29, 0.34),
    oxalates: Interval.zero(),
    vitamins: Vitamins(
      b1: Quantity(Interval.withPowerOfTen(30, 50, -6), null),
      b2: Quantity(Interval.withPowerOfTen(410, 520, -6), null),
      b3: Quantity(Interval.withPowerOfTen(70, 80, -6), null),
      b5: Quantity(Interval.withPowerOfTen(1.4, 1.7, -3), null),
      b6: Quantity(Interval.withPowerOfTen(160, 190, -6), null),
      b7: null,
      b12: Quantity(Interval.withPowerOfTen(0.65, 1.2, -6), null),
      folate: Quantity(Interval.exact(47, -6), null),
      a: VitaminA(Interval.withPowerOfTen(139, 187, -6)),
      c: Quantity.exact_value(0, null, -3),
      d: Quantity.exact_value(2, null, -6),
      e: Quantity(Interval.withPowerOfTen(0.77, 1.47, -3), null),
      k: Quantity.add(
        Quantity.defaultAbsorptionExact(0.3, .k1, -6),
        Quantity.defaultAbsorptionExact(5.6, .animalK2, -6),
      ),
    ),
    minerals: Minerals(
      calcium: Quantity(Interval.withPowerOfTen(54.2, 92.8, -3), null),
      copper: Quantity(Interval.withPowerOfTen(48, 61, -6), null),
      iron: Quantity.defaultAbsorption(
        Interval.withPowerOfTen(1.63, 1.93, -3),
        .nonHemeIron,
      ),
      iodine: Quantity(Interval.withPowerOfTen(17, 53, -6), null),
      magnesium: Quantity(Interval.withPowerOfTen(10.4, 11.7, -3), null),
      manganese: Quantity(Interval.withPowerOfTen(19, 37, -6), null),
      phosphorus: Quantity(Interval.withPowerOfTen(193, 205, -3), null),
      potassium: Quantity(Interval.withPowerOfTen(132, 142, -3), null),
      selenium: Quantity(Interval.withPowerOfTen(2.2, 2.58, -6), null),
      sodium: Quantity(Interval.withPowerOfTen(115, 136, -3), null),
      zinc: Quantity(Interval.withPowerOfTen(0.85, 1.14, -3), null),
    ),
    carbs: Carbs(
      fibers: Interval.exact(0, 0),
      net: Interval(0, 0.12),
      starch: Interval.exact(0, 0),
      sugars: Sugars.zero()..glucose = Interval(0, 0.12),
    ),
    lipids: Lipids(
      cholesterol: Interval.withPowerOfTen(344, 405, -3),
      total: Interval(9.7, 9.9),
      saturated: Interval(2.62, 2.66),
      monounsaturated: Interval(3.6, 3.7),
      polyunsaturated: Interval(1.64, 1.66),
      omega3: Omega3(
        EPA_equivalent: Interval.withPowerOfTen(0, 3, -3),
        DHA_equivalent: Interval.withPowerOfTen(45, 70, -3),
      ).addALA(Interval.withPowerOfTen(50, 65, -3), isMale),
      omega6: Interval(1.290 + 0.130, 1.990 + 0.190),
      trans: Interval(0.05, 0.1),
    ),
    proteins: Proteins(
      total: Quantity(
        Interval(11.8, 13.1),
        will_be_cooked ? Interval.exact(0.90) : Interval(0.50, 0.60),
      ),
    ),
  );
}
