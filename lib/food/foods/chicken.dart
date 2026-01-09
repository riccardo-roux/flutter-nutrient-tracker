import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

const double EGG_MASS_IN_G = 50;
const double EGG_PRICE = 0.24;

///The will_be_cooked argument only affects the absorption here
Food getChickenEgg(bool will_be_cooked) {
  return Food(
    mass: 100,
    price: Interval.exact(EGG_PRICE * 100 / EGG_MASS_IN_G),
    water: Interval.exact(76.3),
    total_kcal: Interval.exact(140),
    choline: Quantity.exact_value(293.8, null),
    salt: Interval(0.29, 0.34),
    vitamins: Vitamins(
      b1: Quantity(Interval(0.03, 0.05), null),
      b2: Quantity(Interval(0.41, 0.52), null),
      b3: Quantity(Interval(0.07, 0.08), null),
      b5: Quantity(Interval(1.4, 1.7), null),
      b6: Quantity(Interval(0.16, 0.19), null),
      b12: Quantity(Interval(0.00065, 0.0012), null),
      folate: Quantity(Interval.exact(0.047), null),
      a: Quantity.defaultAbsorption(Interval(0.139, 0.187), .retinol),
      c: Quantity.exact_value(0, null),
      d: Quantity.exact_value(0.002, null),
      e: Quantity(Interval(0.77, 1.47), null),
      k: Quantity.add(
        Quantity.defaultAbsorptionExact(0.0003, .k1),
        Quantity.defaultAbsorptionExact(0.0056, .animalK2),
      ),
    ),
    minerals: Minerals(
      calcium: Quantity(Interval(54.2, 92.8), null),
      copper: Quantity(Interval(0.048, 0.061), null),
      iron: Quantity(Interval(1.63, 1.93), NON_HEME_IRON_ABSORPTION),
      iodine: Quantity(Interval(0.017, 0.053), null),
      magnesium: Quantity(Interval(10.4, 11.7), null),
      manganese: Quantity(Interval(0.019, 0.037), null),
      phosphorus: Quantity(Interval(193, 205), null),
      potassium: Quantity(Interval(132, 142), null),
      selenium: Quantity(Interval(0.0022, 0.00258), null),
      sodium: Quantity(Interval(115, 136), null),
      zinc: Quantity(Interval(0.85, 1.14), null),
    ),
    carbs: Carbs(
      total: Interval.exact(0.06),
      fibers: Interval.exact(0),
      net: Interval(0.06, 0.4),
      starch: Interval.exact(0),
      sugars: Sugars.zero()..glucose = Interval(0.06, 0.4),
    ),
    lipids: Lipids(
      cholesterol: Interval(344, 405),
      total: Interval(9.7, 9.9),
      saturated: Interval(2.62, 2.66),
      monounsaturated: Interval(3.6, 3.7),
      polyunsaturated: Interval(1.64, 1.66),
      omega3: Omega3(
        EPA: Interval(0, 0.003),
        DHA: Interval(0.0045, 0.0070),
        ALA: Interval(0.0050, 0.0065),
      ),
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
