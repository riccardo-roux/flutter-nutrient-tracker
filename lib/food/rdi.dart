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
          a: VitaminA(retinol: Interval.exact(0.4)),
          k: VitaminK(k1: Interval.exact(0.002)),
        ),
        minerals: Minerals(),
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
