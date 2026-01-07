import 'package:flutter_nutrient_tracker/quantity.dart';

class Lipids {
  Lipids({
    this.cholesterol,
    this.total,
    this.monounsaturated,
    this.polyunsaturated,
    this.omega3,
    this.omega6,
    this.saturated,
    this.trans,
  });

  static const double CALORIES_PER_G = 9;

  Quantity? cholesterol;
  Quantity? total;
  Quantity? monounsaturated;
  Quantity? polyunsaturated;
  Omega3? omega3;
  Quantity? omega6;
  Quantity? saturated;
  Quantity? trans;

  Quantity? get_kcal(double grams) {
    return total?.times_scalar(CALORIES_PER_G * grams / 1000);
  }
}

class Omega3 {
  Omega3({this.total, this.EPA, this.DHA, this.ALA});

  static const ALA_TO_EPA_CONVERSION_POURCENTAGE_MEN = 0.08;
  static const ALA_TO_EPA_CONVERSION_POURCENTAGE_WOMEN = 0.21;

  static const ALA_TO_DHA_CONVERSION_POURCENTAGE = 0.001;

  Quantity? total;
  Quantity? EPA;
  Quantity? DHA;

  ///Very poorly converted to usable EPA/DHA (1-5%)
  Quantity? ALA;
}
