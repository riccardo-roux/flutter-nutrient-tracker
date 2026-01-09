import 'package:flutter_nutrient_tracker/food/absorption.dart';

class Quantity {
  const Quantity(this.value, this.absorption);

  Quantity.exact_value(double value, Interval? absorption)
    : this(Interval.exact(value), absorption);

  Quantity.exact_absorption(Interval value, double absorption)
    : this(value, Interval.exact(absorption));

  Quantity.exact(double value, double absorption)
    : this(Interval.exact(value), Interval.exact(absorption));

  Quantity.defaultAbsorption(Interval value, AbsorptionData data)
    : this(value, getDefaultAbsorption(data));

  Quantity.defaultAbsorptionExact(double value, AbsorptionData data)
    : this(Interval.exact(value), getDefaultAbsorption(data));

  Map toJson() => {"value": value, "absorption": absorption};

  factory Quantity.fromJson(Map map) {
    return Quantity(map["value"], map["absorption"]);
  }

  final Interval value;

  ///in %
  final Interval? absorption;

  Interval raw() {
    return value;
  }

  Interval? absorbed() {
    return Interval.times(value, absorption);
  }

  static Quantity? add(Quantity? a, Quantity? b) {
    if (a == null && b == null) return null;

    final new_raw = Interval.add(a?.value, b?.value)!;
    final new_absorbed = Interval.add(a?.absorbed(), b?.absorbed());

    return Quantity(new_raw, Interval.div(new_absorbed, new_raw));
  }

  static Quantity? times_scalar(Quantity? a, double coef) {
    if (a == null) return null;

    return Quantity(Interval.times_scalar(a.value, coef)!, a.absorption);
  }
}

class Interval {
  const Interval(this.min, this.max);

  const Interval.exact(double value) : this(value, value);

  Map<String, double> toJson() => {"min": min, "max": max};

  factory Interval.fromJson(Map map) {
    return Interval(map["min"], map["max"]);
  }

  final double min;
  final double max;

  static Interval? add(Interval? a, Interval? b) {
    if (a == null && b == null) return null;

    Interval new_a = a ?? Interval.exact(0);
    Interval new_b = b ?? Interval.exact(0);

    return Interval(new_a.min + new_b.min, new_a.max + new_b.max);
  }

  static Interval? sub(Interval? a, Interval? b) {
    if (a == null && b == null) return null;

    Interval new_a = a ?? Interval.exact(0);
    Interval new_b = b ?? Interval.exact(0);

    return Interval(new_a.min - new_b.min, new_a.max - new_b.max);
  }

  static Interval? times_scalar(Interval? a, double coef) {
    if (a == null) return null;

    return Interval(a.min * coef, a.max * coef);
  }

  static Interval? times(Interval? a, Interval? b) {
    if (a == null || b == null) return null;

    return Interval(a.min * b.min, a.max * b.max);
  }

  static Interval? div(Interval? a, Interval? b) {
    if (a == null || b == null) return null;

    return Interval(a.min / b.max, a.max / b.min);
  }

  double average() {
    return (min + max) / 2;
  }

  @override
  String toString({int? precision}) {
    final min_string = min.toStringAsFixed(precision ?? 2);
    final max_string = max.toStringAsFixed(precision ?? 2);

    if (min_string == max_string) {
      return min_string;
    }

    return "$min_string - $max_string";
  }
}
