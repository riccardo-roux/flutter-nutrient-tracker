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

  Interval? cholesterol;
  Interval? total;
  Interval? monounsaturated;
  Interval? polyunsaturated;
  Omega3? omega3;
  Interval? omega6;
  Interval? saturated;
  Interval? trans;

  Interval? get_kcal() {
    return Interval.times_scalar(total, CALORIES_PER_G);
  }

  Lipids times_scalar(double coef) {
    return Lipids(
      cholesterol: Interval.times_scalar(cholesterol, coef),
      total: Interval.times_scalar(total, coef),
      monounsaturated: Interval.times_scalar(monounsaturated, coef),
      polyunsaturated: Interval.times_scalar(polyunsaturated, coef),
      omega3: omega3?.times_scalar(coef),
      omega6: Interval.times_scalar(omega6, coef),
      saturated: Interval.times_scalar(saturated, coef),
      trans: Interval.times_scalar(trans, coef),
    );
  }
}

class Omega3 {
  Omega3({this.EPA, this.DHA, this.ALA});

  static const ALA_TO_EPA_CONVERSION_POURCENTAGE_MEN = 0.08;
  static const ALA_TO_EPA_CONVERSION_POURCENTAGE_WOMEN = 0.21;

  static const ALA_TO_DHA_CONVERSION_POURCENTAGE = 0.001;

  Interval? EPA;
  Interval? DHA;

  ///Very poorly converted to usable EPA/DHA
  Interval? ALA;

  Omega3 times_scalar(double coef) {
    return Omega3(
      EPA: Interval.times_scalar(EPA, coef),
      DHA: Interval.times_scalar(DHA, coef),
      ALA: Interval.times_scalar(ALA, coef),
    );
  }

  Interval? get_equivalent_EPA(bool is_male) {
    return Interval.add(
      EPA,
      Interval.times_scalar(
        ALA,
        is_male
            ? ALA_TO_EPA_CONVERSION_POURCENTAGE_MEN
            : ALA_TO_EPA_CONVERSION_POURCENTAGE_WOMEN,
      ),
    );
  }

  Interval? get_equivalent_DHA() {
    return Interval.add(
      DHA,
      Interval.times_scalar(ALA, ALA_TO_DHA_CONVERSION_POURCENTAGE),
    );
  }
}
