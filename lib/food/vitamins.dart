import 'package:flutter_nutrient_tracker/quantity.dart';

///Everything is in mg
class Vitamins {
  Vitamins({
    this.b1,
    this.b2,
    this.b3,
    this.b5,
    this.b6,
    this.b12,
    this.folate,
    required this.a,
    this.c,
    this.d,
    this.e,
    required this.k,
  });

  Quantity? b1;
  Quantity? b2;
  Quantity? b3;
  Quantity? b5;
  Quantity? b6;
  Quantity? b12;
  Quantity? folate;
  VitaminA a;
  Quantity? c;
  Quantity? d;
  Quantity? e;
  VitaminK k;

  Vitamins times_scalar(double coef) {
    return Vitamins(
      b1: Quantity.times_scalar(b1, coef),
      b2: Quantity.times_scalar(b2, coef),
      b3: Quantity.times_scalar(b3, coef),
      b5: Quantity.times_scalar(b5, coef),
      b6: Quantity.times_scalar(b6, coef),
      b12: Quantity.times_scalar(b12, coef),
      folate: Quantity.times_scalar(folate, coef),
      a: a.times_scalar(coef),
      c: Quantity.times_scalar(c, coef),
      d: Quantity.times_scalar(d, coef),
      e: Quantity.times_scalar(e, coef),
      k: k.times_scalar(coef),
    );
  }

  Vitamins add(Vitamins other) {
    return Vitamins(
      b1: Quantity.add(b1, other.b1),
      b2: Quantity.add(b2, other.b2),
      b3: Quantity.add(b3, other.b3),
      b5: Quantity.add(b5, other.b5),
      b6: Quantity.add(b6, other.b6),
      b12: Quantity.add(b12, other.b12),
      folate: Quantity.add(folate, other.folate),
      a: a.add(other.a),
      c: Quantity.add(c, other.c),
      d: Quantity.add(d, other.d),
      e: Quantity.add(e, other.e),
      k: k.add(other.k),
    );
  }
}

class VitaminA {
  VitaminA({this.retinol, this.beta_carotene});

  static const RETINOL_ABSORPTION = Interval(0.75, 1);
  static const BETA_CAROTENE_ABSORPTION = Interval(0.1, 0.3);

  Interval? retinol;
  Interval? beta_carotene;

  VitaminA times_scalar(double coef) {
    return VitaminA(
      retinol: Interval.times_scalar(retinol, coef),
      beta_carotene: Interval.times_scalar(beta_carotene, coef),
    );
  }

  Interval? get_raw() {
    return Interval.add(retinol, beta_carotene);
  }

  Interval? get_absorbed() {
    if (retinol == null && beta_carotene == null) return null;

    return Interval.add(
      Interval.times(retinol, RETINOL_ABSORPTION),
      Interval.times(beta_carotene, BETA_CAROTENE_ABSORPTION),
    );
  }

  VitaminA add(VitaminA other) {
    return VitaminA(
      retinol: Interval.add(retinol, other.retinol),
      beta_carotene: Interval.add(beta_carotene, other.beta_carotene),
    );
  }
}

class VitaminK {
  VitaminK({this.k1, this.k2});

  static const K1_ABSORPTION = Interval(0.1, 0.2);
  static const K2_ABSORPTION = Interval(0.5, 0.6);

  Interval? k1;
  Interval? k2;

  VitaminK times_scalar(double coef) {
    return VitaminK(
      k1: Interval.times_scalar(k1, coef),
      k2: Interval.times_scalar(k2, coef),
    );
  }

  Interval? get_raw() {
    return Interval.add(k1, k2);
  }

  Interval? get_absorbed() {
    if (k1 == null && k2 == null) return null;

    return Interval.add(
      Interval.times(k1, K1_ABSORPTION),
      Interval.times(k2, K2_ABSORPTION),
    );
  }

  VitaminK add(VitaminK other) {
    return VitaminK(
      k1: Interval.add(k1, other.k1),
      k2: Interval.add(k2, other.k2),
    );
  }
}
