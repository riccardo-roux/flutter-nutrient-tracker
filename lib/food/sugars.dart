import 'package:flutter_nutrient_tracker/quantity.dart';

class Sugars {
  Sugars({
    this.total,
    this.fructose,
    this.galactose,
    this.glucose,
    this.lactose,
    this.maltose,
    this.sucrose,
  });

  Sugars.zero()
    : this(
        total: Interval.exact(0),
        fructose: Interval.exact(0),
        galactose: Interval.exact(0),
        glucose: Interval.exact(0),
        lactose: Interval.exact(0),
        maltose: Interval.exact(0),
        sucrose: Interval.exact(0),
      );

  static const double CALORIES_PER_G = 4;

  Interval? total;
  Interval? fructose;
  Interval? galactose;
  Interval? glucose;
  Interval? lactose;
  Interval? maltose;
  Interval? sucrose;

  Sugars times_scalar(double coef) {
    return Sugars(
      total: Interval.times_scalar(total, coef),
      fructose: Interval.times_scalar(fructose, coef),
      galactose: Interval.times_scalar(galactose, coef),
      glucose: Interval.times_scalar(glucose, coef),
      lactose: Interval.times_scalar(lactose, coef),
      maltose: Interval.times_scalar(maltose, coef),
      sucrose: Interval.times_scalar(sucrose, coef),
    );
  }
}
