import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_nutrient_tracker/components/interval_widget.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

class Carbs {
  Carbs({this.fibers, this.net, this.starch, required this.sugars});

  Carbs.zero()
    : this(
        fibers: Interval.zero(),
        net: Interval.zero(),
        starch: Interval.zero(),
        sugars: Sugars.zero(),
      );

  static const double CALORIES_PER_G = 4;

  Map toJson() => {
    "fibers": fibers,
    "net": net,
    "starch": starch,
    "sugars": sugars,
  };

  factory Carbs.fromJson(Map map) {
    return Carbs(
      fibers: map["fibers"],
      net: map["net"],
      starch: map["starch"],
      sugars: map["sugars"],
    );
  }

  Interval? fibers;
  Interval? net;
  Interval? starch;
  Sugars sugars;

  Interval? get_kcal() {
    return Interval.times_scalar(net, CALORIES_PER_G);
  }

  Carbs times_scalar(double coef) {
    return Carbs(
      fibers: Interval.times_scalar(fibers, coef),
      net: Interval.times_scalar(net, coef),
      starch: Interval.times_scalar(starch, coef),
      sugars: sugars.times_scalar(coef),
    );
  }

  Carbs add(Carbs other) {
    return Carbs(
      fibers: Interval.add(fibers, other.fibers),
      net: Interval.add(net, other.net),
      starch: Interval.add(starch, other.starch),
      sugars: sugars.add(other.sugars),
    );
  }

  Widget getWidget(BuildContext context, Carbs? rdi) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Column(
        children: [
          Text(
            "Carbohydrates",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          IntervalWidget(
            name: "Fibers",
            interval: fibers,
            unit: "g",
            rdiTarget: rdi?.fibers,
          ),
          IntervalWidget(name: "Net carbs", interval: net, unit: "g"),
          IntervalWidget(name: "Starch", interval: starch, unit: "g"),
          sugars.getWidget(context),
        ],
      ),
    );
  }
}
