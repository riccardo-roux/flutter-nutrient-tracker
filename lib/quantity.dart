import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_nutrient_tracker/food/absorption.dart';

class Quantity {
  const Quantity(this.value, this.absorption);

  static Quantity? optional(Interval? value, Interval? absorption) {
    if (value == null) return null;

    return Quantity(value, absorption);
  }

  Quantity.exact_value(double value, Interval? absorption, [int powerOfTen = 0])
    : this(Interval.exact(value, powerOfTen), absorption);

  Quantity.exact_absorption(Interval value, double absorption, int powerOfTen)
    : this(value, Interval.exact(absorption, powerOfTen));

  Quantity.exact(double value, double absorption, int powerOfTen)
    : this(
        Interval.exact(value, powerOfTen),
        Interval.exact(absorption, powerOfTen),
      );

  Quantity.defaultAbsorption(Interval value, AbsorptionData data)
    : this(value, getDefaultAbsorption(data));

  Quantity.defaultAbsorptionExact(
    double value,
    AbsorptionData data,
    int powerOfTen,
  ) : this(Interval.exact(value, powerOfTen), getDefaultAbsorption(data));

  Quantity.zero() : this(Interval.zero(), null);

  Map toJson() => {"value": value, "absorption": absorption};

  factory Quantity.fromJson(Map map) {
    return Quantity(map["value"], map["absorption"]);
  }

  final Interval value;
  final Interval? absorption;

  Interval raw() {
    return value;
  }

  Interval? absorbed() {
    return Interval.times(value, absorption);
  }

  static Quantity? add(Quantity? a, Quantity? b) {
    if (a == null && b == null) return null;

    if (a != null && b != null) {
      final new_raw = Interval.add(a.value, b.value)!;
      final new_absorbed = Interval.add(a.absorbed(), b.absorbed());

      final absorption1 = (new_absorbed?.min ?? 0) / (new_raw.min);
      final absorption2 = (new_absorbed?.max ?? 0) / (new_raw.max);

      if (absorption1 <= absorption2) {
        return Quantity(new_raw, Interval(absorption1, absorption2));
      }

      return Quantity(new_raw, Interval(absorption2, absorption1));
    }

    if (a != null) return a;

    return b;
  }

  static Quantity? times_scalar(Quantity? a, double coef) {
    if (a == null) return null;

    return Quantity(Interval.times_scalar(a.value, coef)!, a.absorption);
  }

  @override
  String toString() {
    return "Value = $value - Absorption = $absorption";
  }
}

///One should always store values in the base unit (g, m, oz, €), not sub-units (kg, mg, km, mm...)
class Interval {
  const Interval(this.min, this.max);

  Interval.withPowerOfTen(double min, double max, int powerOfTen)
    : this(min * math.pow(10, powerOfTen), max * math.pow(10, powerOfTen));

  Interval.exact(double value, [int powerOfTen = 0])
    : this(value * math.pow(10, powerOfTen), value * math.pow(10, powerOfTen));

  const Interval.zero() : this(0, 0);

  Map<String, double> toJson() => {"min": min, "max": max};

  factory Interval.fromJson(Map map) {
    return Interval(map["min"], map["max"]);
  }

  String toStringUnit(String unit) {
    Interval interval = Interval(min, max);

    if (interval.max < 1 && unit == "g") {
      interval = Interval.times_scalar(interval, 1000)!;
      unit = "mg";

      if (interval.max < 1) {
        interval = Interval.times_scalar(interval, 1000)!;
        unit = "μg";

        if (interval.max < 1) {
          interval = Interval.times_scalar(interval, 1000)!;
          unit = "ng";
        }
      }
    }

    return "$interval $unit";
  }

  final double min;
  final double max;

  static Interval? add(Interval? a, Interval? b) {
    if (a == null && b == null) return null;

    Interval new_a = a ?? Interval.exact(0, 0);
    Interval new_b = b ?? Interval.exact(0, 0);

    return Interval(new_a.min + new_b.min, new_a.max + new_b.max);
  }

  static Interval? sub(Interval? a, Interval? b) {
    if (a == null && b == null) return null;

    Interval new_a = a ?? Interval.exact(0, 0);
    Interval new_b = b ?? Interval.exact(0, 0);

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

  ///DO NOT USE FOR VALUES LINKED TOGETHER SUCH AS VALUE AND ITS ABSORPTION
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

  List<TextSpan> toTextSpans({
    int? precision,
    Color? minColor,
    Color? maxColor,
  }) {
    final min_string = min.toStringAsFixed(precision ?? 2);
    final max_string = max.toStringAsFixed(precision ?? 2);

    if (min_string == max_string) {
      return [
        TextSpan(
          text: min_string,
          style: TextStyle(color: minColor),
        ),
      ];
    }

    final min_part = TextSpan(
      text: min_string,
      style: TextStyle(color: minColor),
    );

    final max_part = TextSpan(
      text: max_string,
      style: TextStyle(color: maxColor),
    );

    return [min_part, TextSpan(text: " - "), max_part];
  }
}
