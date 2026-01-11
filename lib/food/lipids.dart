import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_nutrient_tracker/components/interval_widget.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

class Lipids {
  Lipids({
    this.cholesterol,
    this.total,
    this.monounsaturated,
    this.polyunsaturated,
    required this.omega3,
    this.omega6,
    this.saturated,
    this.trans,
  });

  static const double CALORIES_PER_G = 9;

  Map toJson() => {
    "cholesterol": cholesterol,
    "total": total,
    "monounsaturated": monounsaturated,
    "polyunsaturated": polyunsaturated,
    "omega3": omega3,
    "omega6": omega6,
    "saturated": saturated,
    "trans": trans,
  };

  factory Lipids.fromJson(Map map) {
    return Lipids(
      cholesterol: map["cholesterol"],
      total: map["total"],
      monounsaturated: map["monounsaturated"],
      polyunsaturated: map["polyunsaturated"],
      omega3: map["omega3"],
      omega6: map["omega6"],
      saturated: map["saturated"],
      trans: map["trans"],
    );
  }

  ///in mg
  Interval? cholesterol;

  Interval? total;
  Interval? monounsaturated;
  Interval? polyunsaturated;
  Omega3 omega3;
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
      omega3: omega3.times_scalar(coef),
      omega6: Interval.times_scalar(omega6, coef),
      saturated: Interval.times_scalar(saturated, coef),
      trans: Interval.times_scalar(trans, coef),
    );
  }

  Lipids add(Lipids other) {
    return Lipids(
      cholesterol: Interval.add(cholesterol, other.cholesterol),
      total: Interval.add(total, other.total),
      monounsaturated: Interval.add(monounsaturated, other.monounsaturated),
      polyunsaturated: Interval.add(polyunsaturated, other.polyunsaturated),
      omega3: omega3.add(other.omega3),
      omega6: Interval.add(omega6, other.omega6),
      saturated: Interval.add(saturated, other.saturated),
      trans: Interval.add(trans, other.trans),
    );
  }

  Widget getWidget(BuildContext context, Lipids? rdi) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Column(
        children: [
          Text("Lipids", style: Theme.of(context).textTheme.headlineMedium),
          IntervalWidget(name: "Cholesterol", interval: cholesterol, unit: "g"),
          IntervalWidget(name: "Total fat", interval: total, unit: "g"),
          IntervalWidget(
            name: "Monounsaturated fat",
            interval: monounsaturated,
            unit: "g",
          ),
          IntervalWidget(
            name: "Polyunsaturated fat",
            interval: polyunsaturated,
            unit: "g",
          ),
          omega3.getWidget(context, rdi?.omega3),
          IntervalWidget(name: "Omega-6", interval: omega6, unit: "g"),
          IntervalWidget(
            name: "Omega-6/Omega-3 (EPA/DHA equivalent)",
            interval: Interval.div(omega6, omega3.getEquivalentEPA_DHA()),
            unit: "",
            rdiTarget: Interval(0, 5),
          ),
          IntervalWidget(name: "Saturated fat", interval: saturated, unit: "g"),
          IntervalWidget(name: "Trans fat", interval: trans, unit: "g"),
        ],
      ),
    );
  }
}

class Omega3 {
  Omega3({this.EPA_equivalent, this.DHA_equivalent});

  static const ALA_TO_EPA_CONVERSION_POURCENTAGE_MEN = 0.08;
  static const ALA_TO_EPA_CONVERSION_POURCENTAGE_WOMEN = 0.21;

  static const ALA_TO_DHA_CONVERSION_POURCENTAGE = 0.001;

  static const EPA_DHA_EQUIVALENT_RDI = Interval(0.500, double.infinity);

  Map toJson() => {
    "EPA_equivalent": EPA_equivalent,
    "DHA_equivalent": DHA_equivalent,
  };

  factory Omega3.fromJson(Map map) {
    return Omega3(
      EPA_equivalent: map["EPA_equivalent"],
      DHA_equivalent: map["DHA_equivalent"],
    );
  }

  Interval? EPA_equivalent;
  Interval? DHA_equivalent;

  Omega3 times_scalar(double coef) {
    return Omega3(
      EPA_equivalent: Interval.times_scalar(EPA_equivalent, coef),
      DHA_equivalent: Interval.times_scalar(DHA_equivalent, coef),
    );
  }

  Omega3 addALA(Interval ALA, bool? isMale) {
    //if gender is unknown, an interval is used to enforce accuracy
    final coef = isMale == null
        ? Interval(
            ALA_TO_EPA_CONVERSION_POURCENTAGE_MEN,
            ALA_TO_EPA_CONVERSION_POURCENTAGE_WOMEN,
          )
        : Interval.exact(
            isMale
                ? ALA_TO_EPA_CONVERSION_POURCENTAGE_MEN
                : ALA_TO_EPA_CONVERSION_POURCENTAGE_WOMEN,
          );

    return Omega3(
      EPA_equivalent: Interval.add(EPA_equivalent, Interval.times(ALA, coef)),
      DHA_equivalent: Interval.add(
        DHA_equivalent,
        Interval.times_scalar(ALA, ALA_TO_DHA_CONVERSION_POURCENTAGE),
      ),
    );
  }

  Omega3 add(Omega3 other) {
    return Omega3(
      EPA_equivalent: Interval.add(EPA_equivalent, other.EPA_equivalent),
      DHA_equivalent: Interval.add(DHA_equivalent, other.DHA_equivalent),
    );
  }

  Interval? getEquivalentEPA_DHA() {
    return Interval.add(EPA_equivalent, DHA_equivalent);
  }

  Widget getWidget(BuildContext context, Omega3? rdi) {
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Column(
        children: [
          Text("Omega-3", style: Theme.of(context).textTheme.headlineSmall),
          IntervalWidget(
            name: "EPA equivalent",
            interval: EPA_equivalent,
            unit: "g",
            rdiTarget: rdi?.EPA_equivalent,
          ),
          IntervalWidget(
            name: "DHA equivalent",
            interval: DHA_equivalent,
            unit: "g",
            rdiTarget: rdi?.DHA_equivalent,
          ),
          IntervalWidget(
            name: "EPA+DHA equivalent",
            interval: getEquivalentEPA_DHA(),
            unit: "g",
            rdiTarget: EPA_DHA_EQUIVALENT_RDI,
          ),
        ],
      ),
    );
  }
}
