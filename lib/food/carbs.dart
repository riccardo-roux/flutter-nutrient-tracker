import 'package:flutter_nutrient_tracker/quantity.dart';

class Carbs {
  Carbs({
    this.total,
    this.fibers,
    this.net,
    this.starches,
    this.sugars,
    this.added_sugars,
  });

  static const double CALORIES_PER_G = 4;

  Quantity? total;
  Quantity? fibers;
  Quantity? net;
  Quantity? starches;
  Quantity? sugars;
  Quantity? added_sugars;

  Quantity? get_kcal(double grams) {
    Quantity real_carbs;

    if (net != null) {
      real_carbs = net!;
    } else {
      if (total == null) return null;

      real_carbs = total!;

      if (fibers != null) {
        real_carbs = real_carbs.sub(fibers!);
      }

      if (starches != null) {
        real_carbs = real_carbs.sub(starches!);
      }
    }

    return real_carbs.times_scalar(CALORIES_PER_G * grams / 1000);
  }
}
