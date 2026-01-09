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

  Map toJson() => {
    "total": total,
    "fructose": fructose,
    "galactose": galactose,
    "glucose": glucose,
    "lactose": lactose,
    "maltose": maltose,
    "sucrose": sucrose,
  };

  factory Sugars.fromJson(Map map) {
    return Sugars(
      total: map["total"],
      fructose: map["fructose"],
      galactose: map["galactose"],
      glucose: map["glucose"],
      lactose: map["lactose"],
      maltose: map["maltose"],
      sucrose: map["sucrose"],
    );
  }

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

  Sugars add(Sugars other) {
    return Sugars(
      total: Interval.add(total, other.total),
      fructose: Interval.add(fructose, other.fructose),
      galactose: Interval.add(galactose, other.galactose),
      glucose: Interval.add(glucose, other.glucose),
      lactose: Interval.add(lactose, other.lactose),
      maltose: Interval.add(maltose, other.maltose),
      sucrose: Interval.add(sucrose, other.sucrose),
    );
  }
}
