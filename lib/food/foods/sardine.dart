import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

//https://ciqual.anses.fr/#/aliments/26040/european-pilchard-or-sardine-in-olive-oil-canned-drained

const CAN_MASS = 135.0;
const CAN_PRICE_PER_KG = 11.0;

const DRAINED_CAN_MASS = 95.0;
const DRAINED_CAN_PRICE_PER_KG = CAN_PRICE_PER_KG * CAN_MASS / DRAINED_CAN_MASS;

Food getSardineCannedInOliveOilDrained(bool? isMale) {
  return Food(
    mass: 100,
    additional_units: {"drained can": 95},
    price: Interval.exact(DRAINED_CAN_PRICE_PER_KG * DRAINED_CAN_MASS / 1000),
    water: Interval.exact(60.9),
    total_kcal: Interval.exact(224),
    salt: Interval(0.3, 1.8),
    choline: null,
    oxalates: Interval.zero(),
    proteins: Proteins(total: Quantity(Interval(18.2, 26.7), null)),
    carbs: Carbs(net: Interval(0, 0.22), sugars: Sugars.zero()),
    lipids: Lipids(
      total: Interval(6.3, 21),
      saturated: Interval(0.45, 5.7),
      monounsaturated: Interval(2.89, 11.6),
      polyunsaturated: Interval(1, 5.3),
      omega3: Omega3(
        EPA_equivalent: Interval.exact(0.91),
        DHA_equivalent: Interval.exact(0.86),
      ).addALA(Interval.exact(0.091), isMale),
      omega6: Interval.exact(0.79 + 0.064),
      cholesterol: Interval.exact(64.2, -3),
    ),
    minerals: Minerals(
      calcium: Quantity.defaultAbsorptionExact(432, .animalCalcium, -3),
      copper: Quantity.defaultAbsorptionExact(0.13, .animalCopper, -3),
      iron: Quantity.defaultAbsorptionExact(2.5, .hemeIron, -3),
      iodine: Quantity.defaultAbsorptionExact(21.2, .animalIodine, -6),
      magnesium: Quantity.defaultAbsorptionExact(44, .animalMagnesium, -3),
      manganese: Quantity.exact_value(0.13, null, -3),
      phosphorus: Quantity.defaultAbsorptionExact(457, .animalPhosphorus, -3),
      potassium: Quantity.exact_value(412, null, -3),
      selenium: Quantity.defaultAbsorptionExact(42.3, .animalSelenium, -6),
      sodium: Quantity.exact_value(291, null, -3),
      zinc: Quantity.defaultAbsorptionExact(1.8, .animalZinc, -3),
    ),
    vitamins: Vitamins(
      a: VitaminA(Interval.exact(8, -6)),
      d: Quantity.defaultAbsorption(Interval.exact(10.2, -6), .d3),
      e: Quantity.defaultAbsorptionExact(2.43, .e, -3),
      k: Quantity.defaultAbsorptionExact(4.3, .k1, -6),
      c: Quantity.exact_value(0, null),
      b1: Quantity.exact_value(0.03, null, -3),
      b2: Quantity.exact_value(0.16, null, -3),
      b3: Quantity.exact_value(6.47, null, -3),
      b5: Quantity.defaultAbsorptionExact(0.54, .b5, -3),
      b6: Quantity.exact_value(0.22, null, -3),
      folate: Quantity.defaultAbsorptionExact(8.55, .animalFolate, -6),
      b12: Quantity.defaultAbsorptionExact(20, .b12, -6),
    ),
  );
}
