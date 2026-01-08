import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

class Carbs {
  Carbs({this.total, this.fibers, this.net, this.starch, required this.sugars});

  static const double CALORIES_PER_G = 4;

  Interval? total;
  Interval? fibers;
  Interval? net;
  Interval? starch;
  Sugars sugars;

  Interval? get_kcal() {
    Interval real_carbs;

    if (net != null) {
      real_carbs = net!;
    } else {
      if (total == null) return null;

      real_carbs = total!;

      if (fibers != null) {
        real_carbs = Interval.sub(real_carbs, fibers)!;
      }

      if (starch != null) {
        real_carbs = Interval.sub(real_carbs, starch)!;
      }
    }

    return Interval.times_scalar(real_carbs, CALORIES_PER_G);
  }

  Carbs times_scalar(double coef) {
    return Carbs(
      total: Interval.times_scalar(total, coef),
      fibers: Interval.times_scalar(total, coef),
      net: Interval.times_scalar(total, coef),
      starch: Interval.times_scalar(total, coef),
      sugars: sugars.times_scalar(coef),
    );
  }
}
