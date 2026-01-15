import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_nutrient_tracker/components/quantity_widget.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

///Everything is in mg
class Vitamins {
  Vitamins({
    this.b1,
    this.b2,
    this.b3,
    this.b5,
    this.b6,
    this.b7,
    this.b12,
    this.folate,
    this.a,
    this.c,
    this.d,
    this.e,
    this.k,
  });

  Map toJson() => {
    "b1": b1,
    "b2": b2,
    "b3": b3,
    "b5": b5,
    "b6": b6,
    "b7": b7,
    "b12": b12,
    "folate": folate,
    "a": a?.getQuantity(),
    "c": c,
    "d": d,
    "e": e,
    "k": k,
  };

  factory Vitamins.fromJson(Map map) {
    return Vitamins(
      b1: map["b1"],
      b2: map["b2"],
      b3: map["b3"],
      b5: map["b5"],
      b6: map["b6"],
      b7: map["b7"],
      b12: map["b12"],
      folate: map["folate"],
      a: VitaminA(map["a"]),
      c: map["c"],
      d: map["d"],
      e: map["e"],
      k: map["k"],
    );
  }

  Quantity? b1;
  Quantity? b2;
  Quantity? b3;
  Quantity? b5;
  Quantity? b6;
  Quantity? b7;
  Quantity? b12;
  Quantity? folate;
  VitaminA? a;
  Quantity? c;
  Quantity? d;
  Quantity? e;
  Quantity? k;

  Vitamins times_scalar(double coef) {
    return Vitamins(
      b1: Quantity.times_scalar(b1, coef),
      b2: Quantity.times_scalar(b2, coef),
      b3: Quantity.times_scalar(b3, coef),
      b5: Quantity.times_scalar(b5, coef),
      b6: Quantity.times_scalar(b6, coef),
      b7: Quantity.times_scalar(b7, coef),
      b12: Quantity.times_scalar(b12, coef),
      folate: Quantity.times_scalar(folate, coef),
      a: a?.times_scalar(coef),
      c: Quantity.times_scalar(c, coef),
      d: Quantity.times_scalar(d, coef),
      e: Quantity.times_scalar(e, coef),
      k: Quantity.times_scalar(k, coef),
    );
  }

  Vitamins add(Vitamins other) {
    return Vitamins(
      b1: Quantity.add(b1, other.b1),
      b2: Quantity.add(b2, other.b2),
      b3: Quantity.add(b3, other.b3),
      b5: Quantity.add(b5, other.b5),
      b6: Quantity.add(b6, other.b6),
      b7: Quantity.add(b7, other.b7),
      b12: Quantity.add(b12, other.b12),
      folate: Quantity.add(folate, other.folate),
      a: VitaminA.add(a, other.a),
      c: Quantity.add(c, other.c),
      d: Quantity.add(d, other.d),
      e: Quantity.add(e, other.e),
      k: Quantity.add(k, other.k),
    );
  }

  Widget getWidget(BuildContext context, Vitamins? rdi) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Column(
        children: [
          Text("Vitamins", style: Theme.of(context).textTheme.headlineMedium),
          QuantityWidget(
            name: "Vitamin B1",
            quantity: b1,
            unit: "g",
            rdiTarget: rdi?.b1,
          ),
          QuantityWidget(
            name: "Vitamin B2",
            quantity: b2,
            unit: "g",
            rdiTarget: rdi?.b2,
          ),
          QuantityWidget(
            name: "Vitamin B3",
            quantity: b3,
            unit: "g",
            rdiTarget: rdi?.b3,
          ),
          QuantityWidget(
            name: "Vitamin B5",
            quantity: b5,
            unit: "g",
            rdiTarget: rdi?.b5,
          ),
          QuantityWidget(
            name: "Vitamin B6",
            quantity: b6,
            unit: "g",
            rdiTarget: rdi?.b6,
          ),
          QuantityWidget(
            name: "Vitamin B7",
            quantity: b7,
            unit: "g",
            rdiTarget: rdi?.b7,
          ),
          QuantityWidget(
            name: "Vitamin B12",
            quantity: b12,
            unit: "g",
            rdiTarget: rdi?.b12,
          ),
          QuantityWidget(
            name: "Folate",
            quantity: folate,
            unit: "g",
            rdiTarget: rdi?.folate,
          ),
          QuantityWidget(
            name: "Vitamin A",
            quantity: a?.getQuantity(),
            unit: "g",
            rdiTarget: rdi?.a?.getQuantity(),
          ),
          QuantityWidget(
            name: "Vitamin C",
            quantity: c,
            unit: "g",
            rdiTarget: rdi?.c,
          ),
          QuantityWidget(
            name: "Vitamin D",
            quantity: d,
            unit: "g",
            rdiTarget: rdi?.d,
          ),
          QuantityWidget(
            name: "Vitamin E",
            quantity: e,
            unit: "g",
            rdiTarget: rdi?.e,
          ),
          QuantityWidget(
            name: "Vitamin K",
            quantity: k,
            unit: "g",
            rdiTarget: rdi?.k,
          ),
        ],
      ),
    );
  }
}

class VitaminA {
  const VitaminA(this.retinol_equivalent);

  VitaminA.betaCarotene(Interval value)
    : this(Interval.times_scalar(value, BETA_CAROTENE_TO_RETINOL_COEF)!);

  static const BETA_CAROTENE_TO_RETINOL_COEF = 1.0 / 12.0;
  static final RETINOL_ABSORPTION = Interval.exact(0.8);

  final Interval retinol_equivalent;

  Quantity getQuantity() {
    return Quantity(retinol_equivalent, RETINOL_ABSORPTION);
  }

  VitaminA times_scalar(double coef) {
    return VitaminA(Interval.times_scalar(retinol_equivalent, coef)!);
  }

  static VitaminA? add(VitaminA? a, VitaminA? b) {
    final sum = Interval.add(a?.retinol_equivalent, b?.retinol_equivalent);

    return sum == null ? null : VitaminA(sum);
  }

  VitaminA addBetaCarotene(Interval value) {
    return VitaminA(
      Interval.add(
        retinol_equivalent,
        Interval.times_scalar(value, BETA_CAROTENE_TO_RETINOL_COEF),
      )!,
    );
  }
}

class Folate {
  const Folate(this.quantity);

  Folate.animal({required double min_mcg, double? max_mcg})
    : this(
        Quantity.defaultAbsorption(
          Interval.withPowerOfTen(min_mcg, max_mcg ?? min_mcg, -6),
          .animalFolate,
        ),
      );

  Folate.plant({required double min_mcg, double? max_mcg})
    : this(
        Quantity.defaultAbsorption(
          Interval.withPowerOfTen(min_mcg, max_mcg ?? min_mcg, -6),
          .plantFolate,
        ),
      );

  Folate.withCustomAbsorption({
    required double min_mcg,
    double? max_mcg,
    required double min_absorption,
    double? max_absorption,
  }) : this(
         Quantity(
           Interval.withPowerOfTen(min_mcg, max_mcg ?? min_mcg, -6),
           Interval(min_absorption, max_absorption ?? min_absorption),
         ),
       );

  final Quantity quantity;
}
