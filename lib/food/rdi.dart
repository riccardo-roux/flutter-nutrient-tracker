import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

enum GenderData { male, female, pregnantFemale, lactatingFemale }

class RDI {
  const RDI(this.age, this.genderData);

  ///in years
  final double age;
  final GenderData genderData;

  Food? getRDI() {
    switch (age) {
      case <= 0.5:
        return Food(
          mass: 0,
          vitamins: Vitamins(
            a: Quantity.defaultAbsorption(
              Interval.withPowerOfTen(0.4, 0.6, -3),
              .retinol,
            ),
            c: Quantity(Interval.withPowerOfTen(40, double.infinity, -3), null),
            d: Quantity(Interval.withPowerOfTen(0.010, 0.025, -3), null),
            e: Quantity(Interval.withPowerOfTen(4, double.infinity, -3), null),
            k: Quantity.defaultAbsorption(
              Interval.withPowerOfTen(0.002, double.infinity, -3),
              .k1,
            ),
            b1: Quantity(
              Interval.withPowerOfTen(0.2, double.infinity, -3),
              null,
            ),
            b2: Quantity(
              Interval.withPowerOfTen(0.3, double.infinity, -3),
              null,
            ),
            b3: Quantity(Interval.withPowerOfTen(2, double.infinity, -3), null),
            b6: Quantity(
              Interval.withPowerOfTen(0.1, double.infinity, -3),
              null,
            ),
            folate: Quantity(
              Interval.withPowerOfTen(0.065, double.infinity, -3),
              null,
            ),
            b12: Quantity(
              Interval.withPowerOfTen(0.4, double.infinity, -6),
              null,
            ),
            b5: Quantity(
              Interval.withPowerOfTen(1.7, double.infinity, -3),
              null,
            ),
            b7: Quantity(Interval.withPowerOfTen(5, double.infinity, -6), null),
          ),
          minerals: Minerals(
            calcium: Quantity(Interval(0.200, 1), null),
            chromium: Quantity(
              Interval.withPowerOfTen(0.2, double.infinity, -6),
              null,
            ),
            copper: Quantity(
              Interval.withPowerOfTen(0.2, double.infinity, -3),
              null,
            ),
            iodine: Quantity(
              Interval.withPowerOfTen(0.11, double.infinity, -3),
              null,
            ),
            iron: Quantity(Interval.withPowerOfTen(0.27, 40, -3), null),
            magnesium: Quantity(
              Interval.withPowerOfTen(30, double.infinity, -3),
              null,
            ),
            manganese: Quantity(
              Interval.withPowerOfTen(3, double.infinity, -6),
              null,
            ),
            phosphorus: Quantity(Interval(0.100, double.infinity), null),
            selenium: Quantity(Interval.withPowerOfTen(15, 45, -6), null),
            zinc: Quantity(Interval.withPowerOfTen(2, 4, -3), null),
            potassium: Quantity(Interval(0.400, double.infinity), null),
            sodium: Quantity(Interval(0.110, double.infinity), null),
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
}
