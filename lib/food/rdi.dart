import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

enum GenderData { male, female, pregnantFemale, lactatingFemale }

Food? getRDI(double ageInYears, bool isMale, GenderData genderData) {
  switch (ageInYears) {
    case <= 0.5:
      return Food(
        mass: 0,
        vitamins: Vitamins(
          a: Quantity.defaultAbsorption(Interval(0.4, 0.6), .retinol),
          c: Quantity(Interval(40, double.infinity), null),
          d: Quantity(Interval(0.010, 0.025), null),
          e: Quantity(Interval(4, double.infinity), null),
          k: Quantity.defaultAbsorption(Interval(0.002, double.infinity), .k1),
          b1: Quantity(Interval(0.2, double.infinity), null),
          b2: Quantity(Interval(0.3, double.infinity), null),
          b3: Quantity(Interval(2, double.infinity), null),
          b6: Quantity(Interval(0.1, double.infinity), null),
          folate: Quantity(Interval(0.065, double.infinity), null),
          b12: Quantity(Interval(0.0004, double.infinity), null),
          b5: Quantity(Interval(1.7, double.infinity), null),
          b7: Quantity(Interval(0.005, double.infinity), null),
        ),
        minerals: Minerals(
          calcium: Quantity(Interval(200, 1000), null),
          chromium: Quantity(Interval(0.0002, double.infinity), null),
          copper: Quantity(Interval(0.2, double.infinity), null),
          iodine: Quantity(Interval(0.11, double.infinity), null),
          iron: Quantity(Interval(0.27, 40), null),
          magnesium: Quantity(Interval(30, double.infinity), null),
          manganese: Quantity(Interval(0.003, double.infinity), null),
          phosphorus: Quantity(Interval(100, double.infinity), null),
          selenium: Quantity(Interval(0.015, 0.045), null),
          zinc: Quantity(Interval(2, 4), null),
          potassium: Quantity(Interval(400, double.infinity), null),
          sodium: Quantity(Interval(110, double.infinity), null),
        ),
        carbs: Carbs(sugars: Sugars()),
        lipids: Lipids(omega3: Omega3()),
        proteins: Proteins(),
      );
    case <= 1:
      break;
    case <= 3:
      break;
    case <= 8:
      break;
    case <= 13:
      break;
    case <= 18:
      break;
    case <= 30:
      break;
    case <= 50:
      break;
    case 70:
    default:
  }

  return null;
}
